import com.ds.player.AboutPreferenceFragment;
import com.ds.player.MkvMediaHelper;

import java.io.File;
import java.util.Arrays;

public class MkvTestMain {
    public static void main(String[] args) throws Exception {
        for (String path : args) {
            File f = new File(path);
            System.out.println("=== FILE: " + f.getName() + " (exists=" + f.isFile() + ") ===");
            long t0 = System.nanoTime();
            String[] tags = MkvMediaHelper.parseMetadataFromFile(f);
            byte[] cover = MkvMediaHelper.extractMatroskaCoverBytes(f);
            long dtMs = (System.nanoTime() - t0) / 1_000_000L;
            System.out.println("  Elapsed: " + dtMs + " ms");
            System.out.println("  Director     : " + tags[0]);
            System.out.println("  Release date : " + tags[1]);
            System.out.println("  Running time : " + tags[2]);
            System.out.println("  Language     : " + tags[3]);
            System.out.println("  Budget       : " + tags[4]);
            System.out.println("  Box office   : " + tags[5]);
            if (cover != null && cover.length >= 4) {
                System.out.printf("  Cover bytes  : %d bytes (magic=%02X %02X %02X %02X)%n",
                        cover.length, cover[0] & 0xFF, cover[1] & 0xFF, cover[2] & 0xFF, cover[3] & 0xFF);
            } else {
                System.out.println("  Cover bytes  : null");
            }
        }
        int[] checked = MkvMediaHelper.buildFieldCheckedArray(0x7f01);
        System.out.println("Checked array (0x7f01): " + Arrays.toString(checked));
        int acc = 0;
        acc = MkvMediaHelper.accumulateFieldBit(acc, 0x7f12091c);
        acc = MkvMediaHelper.accumulateFieldBit(acc, 0x7f120921);
        System.out.printf("Accumulated bits (resId): 0x%x (expected 0x4200)%n", acc);
        int bitAcc = 0;
        bitAcc = MkvMediaHelper.accumulateFieldBit(bitAcc, MkvMediaHelper.BIT_THUMBNAIL);
        bitAcc = MkvMediaHelper.accumulateFieldBit(bitAcc, MkvMediaHelper.BIT_DIRECTOR);
        bitAcc = MkvMediaHelper.accumulateFieldBit(bitAcc, MkvMediaHelper.BIT_BOX_OFFICE);
        System.out.printf("Accumulated bits (mask): 0x%x (expected 0x4201)%n", bitAcc);
        if (acc != 0x4200 || bitAcc != 0x4201) {
            throw new AssertionError("accumulateFieldBit check failed");
        }
        System.out.println("compareVersions(v1.0.1, 1.0.0) = " + AboutPreferenceFragment.compareVersions("v1.0.1", "1.0.0"));
        System.out.println("compareVersions(v1.0.0, 1.0.0) = " + AboutPreferenceFragment.compareVersions("v1.0.0", "1.0.0"));
    }
}
