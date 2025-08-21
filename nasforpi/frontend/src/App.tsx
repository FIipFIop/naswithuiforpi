import React from 'react'

function App() {
  return (
    <div className="min-h-screen bg-gray-100 flex items-center justify-center">
      <div className="max-w-md mx-auto bg-white rounded-lg shadow-md p-6">
        <h1 className="text-2xl font-bold text-center mb-4">Pi-NAS</h1>
        <p className="text-gray-600 text-center">
          Raspberry Pi Network Attached Storage
        </p>
        <div className="mt-6">
          <button className="w-full bg-blue-500 text-white py-2 px-4 rounded hover:bg-blue-600">
            Get Started
          </button>
        </div>
      </div>
    </div>
  )
}

export default App