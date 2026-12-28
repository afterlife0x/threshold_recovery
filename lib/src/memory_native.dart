import "dart:ffi";
import "dart:typed_data";

// An opaque, side-effecting call into the system C runtime is a DSE
// boundary for Dart AOT. Leaf .address pins this view for this call only.
// GC copies made before this point remain outside our control.
// The name must stay public: Dart 3.5 to 3.7 crash while compiling a private
// @Native function called with .address. memory.dart does not export it.
@Native<Pointer<Void> Function(Pointer<Uint8>, Int, Size)>(
  symbol: "memset",
  isLeaf: true,
)
external Pointer<Void> nativeMemset(
    Pointer<Uint8> bytes, int value, int length);

/// Wipes a writable buffer (only the supplied view). Null is accepted.
void zeroize(Uint8List? buffer) {
  if (buffer != null && buffer.isNotEmpty) {
    nativeMemset(buffer.address, 0, buffer.length);
  }
}
