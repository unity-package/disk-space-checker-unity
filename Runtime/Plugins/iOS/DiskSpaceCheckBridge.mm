#import <Foundation/Foundation.h>
#import <sys/mount.h>
#include <stdint.h>

extern "C" {
    // Số byte còn trống trên phân vùng chứa dữ liệu app (cùng phân vùng với Application.persistentDataPath).
    // Trả về -1 nếu lỗi.
    int64_t _getFreeDiskSpace() {
        @autoreleasepool {
            const char *home = [NSHomeDirectory() fileSystemRepresentation];
            struct statfs stats;
            if (home != NULL && statfs(home, &stats) == 0) {
                return (int64_t)stats.f_bsize * (int64_t)stats.f_bavail;
            }
            return -1;
        }
    }
}
