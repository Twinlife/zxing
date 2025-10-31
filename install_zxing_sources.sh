#! /bin/bash
set -x
echo "Install ZXing source directories..."

ZXING_DIR=src/main/java/com/google/zxing

ZXING_FILES="\
com/google/zxing/BarcodeFormat.java \
com/google/zxing/Binarizer.java \
com/google/zxing/BinaryBitmap.java \
com/google/zxing/ChecksumException.java \
com/google/zxing/common/BitArray.java \
com/google/zxing/common/BitMatrix.java \
com/google/zxing/common/BitSource.java \
com/google/zxing/common/CharacterSetECI.java \
com/google/zxing/common/DecoderResult.java \
com/google/zxing/common/DefaultGridSampler.java \
com/google/zxing/common/detector/MathUtils.java \
com/google/zxing/common/DetectorResult.java \
com/google/zxing/common/GridSampler.java \
com/google/zxing/common/ECIEncoderSet.java \
com/google/zxing/common/PerspectiveTransform.java \
com/google/zxing/common/reedsolomon/GenericGF.java \
com/google/zxing/common/reedsolomon/GenericGFPoly.java \
com/google/zxing/common/reedsolomon/ReedSolomonDecoder.java \
com/google/zxing/common/reedsolomon/ReedSolomonEncoder.java \
com/google/zxing/common/reedsolomon/ReedSolomonException.java \
com/google/zxing/common/StringUtils.java \
com/google/zxing/DecodeHintType.java \
com/google/zxing/EncodeHintType.java \
com/google/zxing/FormatException.java \
com/google/zxing/InvertedLuminanceSource.java \
com/google/zxing/LuminanceSource.java \
com/google/zxing/NotFoundException.java \
com/google/zxing/qrcode/decoder/BitMatrixParser.java \
com/google/zxing/qrcode/decoder/DataBlock.java \
com/google/zxing/qrcode/decoder/DataMask.java \
com/google/zxing/qrcode/decoder/DecodedBitStreamParser.java \
com/google/zxing/qrcode/decoder/Decoder.java \
com/google/zxing/qrcode/decoder/ErrorCorrectionLevel.java \
com/google/zxing/qrcode/decoder/FormatInformation.java \
com/google/zxing/qrcode/decoder/Mode.java \
com/google/zxing/qrcode/decoder/QRCodeDecoderMetaData.java \
com/google/zxing/qrcode/decoder/Version.java \
com/google/zxing/qrcode/detector/AlignmentPatternFinder.java \
com/google/zxing/qrcode/detector/AlignmentPattern.java \
com/google/zxing/qrcode/detector/Detector.java \
com/google/zxing/qrcode/detector/FinderPatternFinder.java \
com/google/zxing/qrcode/detector/FinderPatternInfo.java \
com/google/zxing/qrcode/detector/FinderPattern.java \
com/google/zxing/qrcode/encoder/BlockPair.java \
com/google/zxing/qrcode/encoder/ByteMatrix.java \
com/google/zxing/qrcode/encoder/Encoder.java \
com/google/zxing/qrcode/encoder/MaskUtil.java \
com/google/zxing/qrcode/encoder/MatrixUtil.java \
com/google/zxing/qrcode/encoder/QRCode.java \
com/google/zxing/qrcode/encoder/MinimalEncoder.java \
com/google/zxing/qrcode/QRCodeReader.java \
com/google/zxing/qrcode/QRCodeWriter.java \
com/google/zxing/ReaderException.java \
com/google/zxing/Reader.java \
com/google/zxing/Result.java \
com/google/zxing/ResultMetadataType.java \
com/google/zxing/ResultPointCallback.java \
com/google/zxing/ResultPoint.java \
com/google/zxing/WriterException.java \
com/google/zxing/Writer.java \
"

rm -f ${ZXING_DIR}

for file in ${ZXING_FILES}
do
    directory=`dirname ${file}`
    mkdir -p src/main/java/${directory}
    cp $1/core/src/main/java/${file} src/main/java/${directory}
done
