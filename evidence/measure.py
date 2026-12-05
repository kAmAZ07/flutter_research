"""Measure ink bounding boxes in the same regions of the three 412 x 844 PNGs. Requires Pillow."""
from pathlib import Path
from PIL import Image, ImageChops

evidence = Path(__file__).resolve().parent
paths = [evidence.parent / 'reference' / 'reference.png', evidence / 'v1.png', evidence / 'v2.png']
regions = [(20, 335, 390, 400), (20, 500, 390, 560)]
for p in paths:
    image = Image.open(p).convert('L')
    assert image.size == (412, 844)
    sizes = []
    for rect in regions:
        box = image.crop(rect).point(lambda v: 255 if v < 105 else 0).getbbox()
        sizes.append((box[2] - box[0], box[3] - box[1]))
    print(p.name, 'Everyday:', sizes[0], 'Reserve Savings:', sizes[1])
a, b = [Image.open(p).convert('RGB') for p in paths[1:]]
diff=ImageChops.difference(a,b)
for r in regions:
    diff.paste((0,0,0),r)
print('Pixels differ outside the two amount regions:', diff.getbbox() is not None)
