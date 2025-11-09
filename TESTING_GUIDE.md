# Testing Guide for EvacQ8 with ResQLink Integration

## What Was Fixed

### 1. Routing Performance (Safest Mode)
- **Problem**: Safest mode was taking too long because it tried too many detour routes
- **Solution**: 
  - Limited detour candidates from 40 to 15 points
  - Reduced attempts from unlimited to 8 maximum
  - Added parallel processing with `Promise.allSettled` instead of sequential
  - Added 8-second timeout for detour planning
  - Added loading indicator ("Calculating..." button state)

### 2. ResQLink Messaging
- **Improvements**:
  - Better error handling and status messages
  - Connection status indicator (Connected/Disconnected)
  - Button disabled during send to prevent double-sends
  - Better error messages in toast notifications
  - Auto-connect feedback

## How to Test

### Step 1: Start the Backend Server

**Option A: Use the all-in-one script**
```bash
start_all.bat
```

**Option B: Manual start**
```bash
cd ResQLink\cmd\meshcomm
go run . -port 6000 -nick EMS_Main -api-port 3001 -same_string meshcomm
```

The server should start on `http://localhost:3001`

### Step 2: Open the Map Interface

1. Open `index.html` in your browser (or it should open automatically with `start_all.bat`)
2. The map should load with your current location

### Step 3: Test Routing

1. **Set Origin**: 
   - Click "Use My Location" or type an address in "From"
   - Or click on the map to set origin

2. **Set Destination**:
   - Type an address in "To" field
   - Or click on the map to set destination

3. **Test Fastest Mode**:
   - Click "Fastest" button
   - Click "Start"
   - Should calculate quickly (1-2 seconds)

4. **Test Safest Mode**:
   - Click "Safest" button  
   - Click "Start"
   - Should calculate within 8-10 seconds (much faster than before)
   - If there are hazards, it will find detours
   - If no hazards, it shows fastest route

### Step 4: Test ResQLink Messaging

1. **Open ResQLink Panel**:
   - Click the "ResQLink" button in the top bar
   - Or expand "ResQLink Messaging" in the right panel

2. **Connect**:
   - Verify API URL is `http://localhost:3001`
   - Click "Connect" button
   - Status should change to "Connected" (green)

3. **Send a Message**:
   - Type a message in the input field
   - Click "Send" or press Enter
   - Message should appear in the messages list
   - Toast notification should say "Message sent"

4. **Receive Messages**:
   - Messages are polled every 2 seconds
   - New messages appear automatically
   - If a message contains coordinates (e.g., "43.65,-79.38"), a marker appears on the map

5. **Test with Location**:
   - Send a message like: "Emergency at 43.6535,-79.3839"
   - A blue marker should appear on the map at that location
   - Click the marker to see the message

### Step 5: Test Multi-Node (Optional)

On another computer or terminal:

```bash
cd ResQLink\cmd\meshcomm
go run . -port 6001 -nick Client -api-port 3002 -same_string meshcomm
```

- Both nodes should discover each other via mDNS
- Messages sent from one node appear on the other
- Each node has its own API endpoint (3001 and 3002)

## Troubleshooting

### Routing Issues
- **"Routing failed"**: Check internet connection (uses OSRM API)
- **Takes too long**: Safest mode with many hazards may take 8-10 seconds max
- **No route found**: Make sure origin and destination are valid locations

### ResQLink Issues
- **"Disconnected" status**: 
  - Check if server is running on port 3001
  - Verify API URL is correct
  - Check browser console for errors
- **Messages not sending**:
  - Check server console for errors
  - Verify CORS is enabled (should be automatic)
  - Check browser console for network errors
- **Messages not receiving**:
  - Click "Connect" button
  - Check that polling is active (status should be "Connected")
  - Verify server is receiving messages (check server console)

## Performance Notes

- **Fastest mode**: ~1-2 seconds (just sorts routes by duration)
- **Safest mode (no hazards)**: ~1-2 seconds (uses fastest route)
- **Safest mode (with hazards)**: 
  - If route avoids hazards: ~1-2 seconds
  - If detour needed: ~5-8 seconds (limited by timeout)
  - Maximum wait: 8 seconds (then shows fastest route with warning)

## API Endpoints

- `GET /api/messages` - Retrieve all messages
- `POST /api/send` - Send a new message
  - Body: `{"message": "your message here"}`

Both endpoints support CORS and return JSON.

