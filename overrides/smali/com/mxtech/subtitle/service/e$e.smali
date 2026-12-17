.class public final Lcom/mxtech/subtitle/service/e$e;
.super Lpa0;
.source "SubtitleFinder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mxtech/subtitle/service/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "e"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lpa0<",
        "LPW;",
        "Ljava/lang/Void;",
        "Lcom/mxtech/subtitle/service/e$d;",
        ">;"
    }
.end annotation


# instance fields
.field public final d:Ljava/lang/String;

.field public final e:[Ljava/util/Locale;

.field public final k:Ljava/lang/String;

.field public final synthetic n:Lcom/mxtech/subtitle/service/e;


# direct methods
.method public constructor <init>(Lcom/mxtech/subtitle/service/e;Ljava/lang/String;[Ljava/util/Locale;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/mxtech/subtitle/service/e$e;->n:Lcom/mxtech/subtitle/service/e;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object p2, p0, Lcom/mxtech/subtitle/service/e$e;->d:Ljava/lang/String;

    .line 7
    .line 8
    iput-object p3, p0, Lcom/mxtech/subtitle/service/e$e;->e:[Ljava/util/Locale;

    .line 9
    .line 10
    iput-object p4, p0, Lcom/mxtech/subtitle/service/e$e;->k:Ljava/lang/String;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    .line 1
    check-cast p1, [LPW;

    .line 2
    .line 3
    const-string v0, "MX.SubtitleFinder"

    .line 4
    .line 5
    sget-object v1, LlV;->A:LM90;

    .line 6
    .line 7
    iget-object v1, v1, LM90;->d:Landroid/content/SharedPreferences;

    .line 8
    .line 9
    const-string v2, "local_subtitle_config"

    .line 10
    .line 11
    const/4 v3, 0x0

    .line 12
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    const/4 v2, 0x1

    .line 17
    if-ne v1, v2, :cond_0

    .line 18
    .line 19
    const/4 v3, 0x0

    .line 20
    :cond_0
    sget v1, Lcom/mxtech/subtitle/service/e;->d:I

    .line 21
    .line 22
    const/4 v1, 0x0

    .line 23
    :try_start_0
    sget-object v2, LlV;->A:LM90;

    .line 24
    .line 25
    const-string v4, ".cr.os"

    .line 26
    .line 27
    iget-object v2, v2, LM90;->d:Landroid/content/SharedPreferences;

    .line 28
    .line 29
    invoke-interface {v2, v4, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 33
    const-string v4, ""

    .line 34
    .line 35
    iget-object v5, p0, Lcom/mxtech/subtitle/service/e$e;->k:Ljava/lang/String;

    .line 36
    .line 37
    iget-object v6, p0, Lcom/mxtech/subtitle/service/e$e;->e:[Ljava/util/Locale;

    .line 38
    .line 39
    const-string v7, "direct"

    .line 40
    .line 41
    if-eqz v2, :cond_2

    .line 42
    .line 43
    if-nez v3, :cond_2

    .line 44
    .line 45
    :try_start_1
    iget-object v2, p0, Lcom/mxtech/subtitle/service/e$e;->n:Lcom/mxtech/subtitle/service/e;

    .line 46
    .line 47
    iget-object v8, p0, Lcom/mxtech/subtitle/service/e$e;->d:Ljava/lang/String;

    .line 48
    .line 49
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 50
    .line 51
    .line 52
    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    .line 53
    .line 54
    .line 55
    move-result v2

    .line 56
    const v9, 0x6a358bc7

    .line 57
    .line 58
    .line 59
    if-eq v2, v9, :cond_1

    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_1
    const-string v2, "opensubtitles.org"

    .line 63
    .line 64
    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 65
    .line 66
    .line 67
    move-result v2

    .line 68
    :goto_0
    new-instance v2, Lcom/mxtech/subtitle/service/b;

    .line 69
    .line 70
    invoke-direct {v2}, Lcom/mxtech/subtitle/service/b;-><init>()V

    .line 71
    .line 72
    .line 73
    invoke-virtual {v2, p1, v6, v5}, Lcom/mxtech/subtitle/service/b;->E([LPW;[Ljava/util/Locale;Ljava/lang/String;)[Lbu0;

    .line 74
    .line 75
    .line 76
    move-result-object v2
    :try_end_1
    .catch Lcom/mxtech/subtitle/service/SubtitleService$NoNetworkException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Lcom/mxtech/subtitle/service/SubtitleService$SubtitleServiceException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 77
    goto :goto_5

    .line 78
    :catch_0
    move-exception p1

    .line 79
    goto/16 :goto_c

    .line 80
    .line 81
    :catch_1
    move-exception v2

    .line 82
    goto :goto_1

    .line 83
    :catch_2
    move-exception p1

    .line 84
    goto :goto_2

    .line 85
    :goto_1
    :try_start_2
    const-string v8, "an exception occurred while getting subs through xml-rpc. retrying through rest APIs."

    .line 86
    .line 87
    invoke-static {v0, v8, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 88
    .line 89
    .line 90
    goto :goto_4

    .line 91
    :goto_2
    invoke-static {v0, v4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 92
    .line 93
    .line 94
    new-instance v2, Lcom/mxtech/subtitle/service/e$d;

    .line 95
    .line 96
    invoke-direct {v2, p1, v7}, Lcom/mxtech/subtitle/service/e$d;-><init>(Lcom/mxtech/subtitle/service/SubtitleService$SubtitleServiceException;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 97
    .line 98
    .line 99
    :goto_3
    move-object v1, v2

    .line 100
    goto/16 :goto_d

    .line 101
    .line 102
    :cond_2
    :goto_4
    move-object v2, v1

    .line 103
    :goto_5
    const-string v8, "server"

    .line 104
    .line 105
    const-string v9, "an exception occurred while getting subs through REST API."

    .line 106
    .line 107
    if-eqz v2, :cond_3

    .line 108
    .line 109
    :try_start_3
    array-length v10, v2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 110
    if-nez v10, :cond_4

    .line 111
    .line 112
    :cond_3
    if-nez v3, :cond_4

    .line 113
    .line 114
    :try_start_4
    new-instance v10, Lcom/mxtech/subtitle/service/c;

    .line 115
    .line 116
    invoke-direct {v10}, Lcom/mxtech/subtitle/service/b;-><init>()V

    .line 117
    .line 118
    .line 119
    invoke-virtual {v10, p1, v6, v5}, Lcom/mxtech/subtitle/service/c;->E([LPW;[Ljava/util/Locale;Ljava/lang/String;)[Lbu0;

    .line 120
    .line 121
    .line 122
    move-result-object v2
    :try_end_4
    .catch Lcom/mxtech/subtitle/service/SubtitleService$NoNetworkException; {:try_start_4 .. :try_end_4} :catch_4
    .catch Lcom/mxtech/subtitle/service/SubtitleService$SubtitleServiceException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 123
    goto :goto_8

    .line 124
    :catch_3
    move-exception v7

    .line 125
    goto :goto_6

    .line 126
    :catch_4
    move-exception p1

    .line 127
    goto :goto_7

    .line 128
    :goto_6
    :try_start_5
    invoke-static {v0, v9, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 129
    .line 130
    .line 131
    sget v10, Lcom/mxtech/subtitle/service/e;->d:I

    .line 157
    new-instance p1, Lcom/mxtech/subtitle/service/e$d;

    .line 158
    .line 159
    invoke-direct {p1, v7, v8}, Lcom/mxtech/subtitle/service/e$d;-><init>(Lcom/mxtech/subtitle/service/SubtitleService$SubtitleServiceException;Ljava/lang/String;)V

    .line 160
    .line 161
    .line 162
    move-object v1, p1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 163
    goto :goto_d

    .line 164
    :goto_7
    :try_start_6
    invoke-static {v0, v4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 165
    .line 166
    .line 167
    new-instance v2, Lcom/mxtech/subtitle/service/e$d;

    .line 168
    .line 169
    invoke-direct {v2, p1, v7}, Lcom/mxtech/subtitle/service/e$d;-><init>(Lcom/mxtech/subtitle/service/SubtitleService$SubtitleServiceException;Ljava/lang/String;)V

    .line 170
    .line 171
    .line 172
    goto :goto_3

    .line 173
    :cond_4
    :goto_8
    if-eqz v2, :cond_5

    .line 174
    .line 175
    array-length v10, v2

    .line 176
    if-nez v10, :cond_6

    .line 177
    .line 178
    :cond_5
    if-eqz v3, :cond_6

    .line 179
    .line 180
    sget v2, Lcom/mxtech/subtitle/service/e;->d:I
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    .line 181
    .line 182
    :try_start_7
    new-instance v2, Lcom/mxtech/subtitle/service/a;

    .line 183
    .line 184
    invoke-direct {v2}, Lcom/mxtech/subtitle/service/a;-><init>()V

    .line 185
    .line 186
    .line 187
    invoke-virtual {v2, p1, v6, v5}, Lcom/mxtech/subtitle/service/a;->E([LPW;[Ljava/util/Locale;Ljava/lang/String;)[Lbu0;

    .line 188
    .line 189
    .line 190
    move-result-object v2
    :try_end_7
    .catch Lcom/mxtech/subtitle/service/SubtitleService$NoNetworkException; {:try_start_7 .. :try_end_7} :catch_6
    .catch Lcom/mxtech/subtitle/service/SubtitleService$SubtitleServiceException; {:try_start_7 .. :try_end_7} :catch_5
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    .line 191
    goto :goto_b

    .line 192
    :catch_5
    move-exception p1

    .line 193
    goto :goto_9

    .line 194
    :catch_6
    move-exception p1

    .line 195
    goto :goto_a

    .line 196
    :goto_9
    :try_start_8
    invoke-static {v0, v9, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 197
    .line 198
    .line 199
    new-instance v2, Lcom/mxtech/subtitle/service/e$d;

    .line 200
    .line 201
    invoke-direct {v2, p1, v8}, Lcom/mxtech/subtitle/service/e$d;-><init>(Lcom/mxtech/subtitle/service/SubtitleService$SubtitleServiceException;Ljava/lang/String;)V

    .line 202
    .line 203
    .line 204
    goto :goto_3

    .line 205
    :goto_a
    invoke-static {v0, v4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 206
    .line 207
    .line 208
    new-instance v2, Lcom/mxtech/subtitle/service/e$d;

    .line 209
    .line 210
    invoke-direct {v2, p1, v8}, Lcom/mxtech/subtitle/service/e$d;-><init>(Lcom/mxtech/subtitle/service/SubtitleService$SubtitleServiceException;Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    .line 211
    .line 212
    .line 213
    goto :goto_3

    .line 214
    :cond_6
    move-object v8, v7

    .line 215
    :goto_b
    if-eqz v2, :cond_7

    .line 216
    .line 217
    array-length p1, v2

    .line 218
    if-lez p1, :cond_7

    .line 219
    .line 220
    invoke-static {v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 221
    .line 222
    .line 223
    :cond_7
    new-instance v1, Lcom/mxtech/subtitle/service/e$d;

    .line 224
    .line 225
    invoke-direct {v1, v2, v8}, Lcom/mxtech/subtitle/service/e$d;-><init>([Lbu0;Ljava/lang/String;)V

    .line 226
    .line 227
    .line 228
    goto :goto_d

    .line 229
    :goto_c
    const-string v2, "en error occurred while searching subtitles online"

    .line 230
    .line 231
    invoke-static {v0, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 232
    .line 233
    .line 234
    :goto_d
    return-object v1
.end method

.method public final onCancelled()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/mxtech/subtitle/service/e$e;->n:Lcom/mxtech/subtitle/service/e;

    .line 2
    .line 3
    iget-object v0, v0, Lcom/mxtech/subtitle/service/e;->a:Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public final onPostExecute(Ljava/lang/Object;)V
    .locals 6

    .line 1
    check-cast p1, Lcom/mxtech/subtitle/service/e$d;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/mxtech/subtitle/service/e$e;->n:Lcom/mxtech/subtitle/service/e;

    .line 4
    .line 5
    iget-object v0, v1, Lcom/mxtech/subtitle/service/e;->a:Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_1

    .line 12
    .line 13
    if-eqz p1, :cond_1

    .line 14
    .line 15
    iget-object v4, p1, Lcom/mxtech/subtitle/service/e$d;->b:Lcom/mxtech/subtitle/service/SubtitleService$SubtitleServiceException;

    .line 16
    .line 17
    if-eqz v4, :cond_0

    .line 18
    .line 19
    iget-object v0, v1, Lcom/mxtech/subtitle/service/e;->b:Lcom/mxtech/subtitle/service/f;

    .line 20
    .line 21
    iget-object v5, p1, Lcom/mxtech/subtitle/service/e$d;->c:Ljava/lang/String;

    .line 22
    .line 23
    const/4 v3, 0x0

    .line 24
    iget-object v2, p0, Lcom/mxtech/subtitle/service/e$e;->d:Ljava/lang/String;

    .line 25
    .line 26
    invoke-virtual/range {v0 .. v5}, Lcom/mxtech/subtitle/service/f;->j(Lcom/mxtech/subtitle/service/e;Ljava/lang/String;[Lbu0;Lcom/mxtech/subtitle/service/SubtitleService$SubtitleServiceException;Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_0
    iget-object v0, v1, Lcom/mxtech/subtitle/service/e;->b:Lcom/mxtech/subtitle/service/f;

    .line 31
    .line 32
    const/4 v2, 0x1

    .line 33
    iput-boolean v2, v0, Lcom/mxtech/subtitle/service/f;->z:Z

    .line 34
    .line 35
    iget-object v5, p1, Lcom/mxtech/subtitle/service/e$d;->c:Ljava/lang/String;

    .line 36
    .line 37
    iget-object v2, p0, Lcom/mxtech/subtitle/service/e$e;->d:Ljava/lang/String;

    .line 38
    .line 39
    const/4 v4, 0x0

    .line 40
    iget-object v3, p1, Lcom/mxtech/subtitle/service/e$d;->a:[Lbu0;

    .line 41
    .line 42
    invoke-virtual/range {v0 .. v5}, Lcom/mxtech/subtitle/service/f;->j(Lcom/mxtech/subtitle/service/e;Ljava/lang/String;[Lbu0;Lcom/mxtech/subtitle/service/SubtitleService$SubtitleServiceException;Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    :cond_1
    :goto_0
    return-void
.end method

.method public final onPreExecute()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/mxtech/subtitle/service/e$e;->n:Lcom/mxtech/subtitle/service/e;

    .line 2
    .line 3
    iget-object v0, v0, Lcom/mxtech/subtitle/service/e;->a:Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    return-void
.end method
