# EvacQ8 - Integrated Safety Route & Hazard Reporter with ResQLink P2P Messaging

A comprehensive emergency evacuation and hazard reporting system that combines safe route planning with peer-to-peer mesh communication for emergency situations.

## Features

### 🗺️ Interactive Map & Routing
- **Safe Route Planning**: Calculate safest routes avoiding hazard zones
- **Fast Route Planning**: Quickest route calculation
- **Hazard Visualization**: View hazard polygons, buffers, and safety zones
- **Real-time Location**: GPS integration for current location
- **Hazard Reporting**: Report and mark hazards on the map with photos

### 📡 ResQLink P2P Messaging
- **Mesh Network Communication**: Peer-to-peer messaging that works without internet
- **Emergency Messaging**: Send and receive emergency messages via P2P network
- **Location-Aware Messages**: Messages with coordinates automatically show on map
- **Dual Interface**: 
  - **Map Interface**: For citizens to send emergency messages
  - **EMS Dashboard**: For emergency services to monitor all messages

## Architecture

### Frontend
- **Main Map Interface** (`index.html`): Integrated routing and hazard reporting
- **EMS Dashboard** (`ems_dashboard.html`): Emergency services message monitoring

### Backend
- **ResQLink/MeshComm**: Go-based P2P mesh networking using libp2p
- **HTTP API**: REST endpoints for message sending/receiving
- **GossipSub**: P2P message broadcasting protocol
- **mDNS**: Automatic peer discovery on local network

## Quick Start

### Prerequisites
- Go 1.24+ installed
- Modern web browser
- Windows 10/11 (for batch scripts)

### Installation

1. **Start the Backend Server**:
   ```bash
   start_all.bat
   ```
   This will:
   - Start the ResQLink P2P server on port 3001
   - Open the map interface in your browser
   - Open the EMS dashboard in your browser

2. **Or Start Manually**:
   ```bash
   cd ResQLink\cmd\meshcomm
   go run . -port 6000 -nick EMS_Main -api-port 3001 -same_string meshcomm
   ```

3. **Access the Interfaces**:
   - Map Interface: `index.html` (opens automatically)
   - EMS Dashboard: `ems_dashboard.html` (opens automatically)
   - API: `http://localhost:3001/api/messages`

## Usage

### Map Interface (Citizens)
1. Set your origin (click "Use My Location" or enter address)
2. Set your destination
3. Choose "Safest" or "Fastest" route mode
4. Click "Start" to calculate route
5. Use "ResQLink" button to send emergency messages
6. Report hazards using the "Report Hazard" panel

### EMS Dashboard
1. Dashboard auto-connects on load
2. All messages from citizens appear automatically
3. Messages with location coordinates show "View on Map" links
4. Real-time message updates every 2 seconds

### ResQLink Messaging
- **Sending**: Type message and click "Send" (or press Enter)
- **Receiving**: Messages appear automatically via P2P network
- **Location Messages**: Include coordinates like "43.65,-79.38" to show on map
- **Multi-Node**: Run multiple nodes on different computers for mesh network

## API Endpoints

- `GET /api/messages` - Retrieve all messages
- `POST /api/send` - Send a message
  ```json
  {
    "message": "Your message here"
  }
  ```

## Project Structure

```
FinalMEC/
├── index.html              # Main map interface
├── ems_dashboard.html      # EMS message dashboard
├── start_all.bat           # Startup script
├── ResQLink/               # P2P messaging backend
│   ├── cmd/meshcomm/      # Main server application
│   ├── internal/p2p/       # P2P networking components
│   └── frontend/           # React frontend (optional)
└── README.md               # This file
```

## Technologies

- **Frontend**: HTML5, CSS3, JavaScript, Leaflet.js, Turf.js
- **Backend**: Go, libp2p, GossipSub, mDNS
- **Routing**: OSRM (Open Source Routing Machine)
- **Geocoding**: Photon API

## Network Requirements

- All nodes must be on the same local network
- Windows Firewall may prompt for network access (allow it)
- mDNS service required for peer discovery

## Troubleshooting

### Server Won't Start
- Check Go is installed: `go version`
- Ensure port 3001 is not in use
- Check firewall settings

### Messages Not Appearing
- Verify server is running
- Check browser console for errors
- Ensure both interfaces are connected (status should show "Connected")
- Verify nodes are on same network

### P2P Connection Issues
- Allow Windows Firewall prompts
- Ensure both nodes use same `-same_string` parameter
- Check network connectivity between nodes

## License

This project is part of a disaster management system for emergency evacuation and communication.

## Contributing

This is a project for emergency management and safety systems.

