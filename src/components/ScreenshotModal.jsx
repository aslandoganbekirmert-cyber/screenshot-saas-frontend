export default function ScreenshotModal({ screenshot, onClose }) {
  const handleDownload = () => {
    const link = document.createElement('a');
    link.href = screenshot.screenshot_url;
    link.download = `screenshot-${new URL(screenshot.url).hostname}-${Date.now()}.png`;
    document.body.appendChild(link);
    link.click();
    document.body.removeChild(link);
  };

  return (
    <div
      className="fixed inset-0 bg-black bg-opacity-90 flex items-center justify-center z-50 p-4"
      onClick={onClose}
    >
      <div
        className="relative max-w-7xl max-h-[90vh] w-full"
        onClick={(e) => e.stopPropagation()}
      >
        {/* Header */}
        <div className="bg-white rounded-t-xl shadow-lg px-6 py-4 flex justify-between items-center">
          <div className="flex-1 min-w-0">
            <h3 className="text-lg font-semibold text-gray-900 truncate">
              {new URL(screenshot.url).hostname}
            </h3>
            <a
              href={screenshot.url}
              target="_blank"
              rel="noopener noreferrer"
              className="text-sm text-blue-600 hover:text-blue-700 truncate block"
            >
              {screenshot.url}
            </a>
          </div>
          <div className="flex items-center space-x-2 ml-4">
            <button
              onClick={handleDownload}
              className="p-2 text-blue-600 hover:bg-blue-50 rounded-lg transition duration-150"
              title="Download screenshot"
            >
              <svg
                className="w-6 h-6"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  strokeLinecap="round"
                  strokeLinejoin="round"
                  strokeWidth={2}
                  d="M4 16v1a3 3 0 003 3h10a3 3 0 003-3v-1m-4-4l-4 4m0 0l-4-4m4 4V4"
                />
              </svg>
            </button>
            <button
              onClick={onClose}
              className="p-2 text-gray-600 hover:bg-gray-100 rounded-lg transition duration-150"
              title="Close"
            >
              <svg
                className="w-6 h-6"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  strokeLinecap="round"
                  strokeLinejoin="round"
                  strokeWidth={2}
                  d="M6 18L18 6M6 6l12 12"
                />
              </svg>
            </button>
          </div>
        </div>

        {/* Image Container */}
        <div className="bg-gray-100 rounded-b-xl shadow-lg overflow-auto max-h-[calc(90vh-80px)]">
          <img
            src={screenshot.screenshot_url}
            alt={screenshot.url}
            className="w-full h-auto"
          />
        </div>

        {/* Info Footer */}
        <div className="absolute bottom-0 left-0 right-0 bg-white bg-opacity-90 backdrop-blur-sm px-6 py-3 rounded-b-xl">
          <div className="flex items-center justify-between text-sm text-gray-600">
            <span>
              Created: {new Date(screenshot.created_at).toLocaleString()}
            </span>
            <span className="text-xs text-gray-500">
              Press ESC or click outside to close
            </span>
          </div>
        </div>
      </div>
    </div>
  );
}
