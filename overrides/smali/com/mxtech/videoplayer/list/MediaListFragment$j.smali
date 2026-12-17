.class public final Lcom/mxtech/videoplayer/list/MediaListFragment$j;
.super Ljava/lang/Object;
.source "MediaListFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mxtech/videoplayer/list/MediaListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "j"
.end annotation


# instance fields
.field public final d:Landroid/widget/ListView;

.field public final e:Landroid/widget/CheckBox;


# direct methods
.method public constructor <init>(Lcom/mxtech/videoplayer/list/MediaListFragment;)V
    .locals 16
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InflateParams"
        }
    .end annotation

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    const/16 v2, 0xf

    .line 9
    .line 10
    new-array v2, v2, [Ljava/lang/CharSequence;

    .line 11
    .line 12
    const v3, 0x7f12080e

    .line 13
    .line 14
    .line 15
    invoke-virtual {v1, v3}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v3

    .line 19
    const/16 v4, 0xa

    .line 20
    .line 21
    const/16 v5, 0x20

    .line 22
    .line 23
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v3

    .line 27
    const/4 v6, 0x0

    .line 28
    aput-object v3, v2, v6

    .line 29
    .line 30
    const v3, 0x7f1208eb

    .line 31
    .line 32
    .line 33
    invoke-virtual {v1, v3}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v3

    .line 37
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v3

    .line 41
    const/4 v7, 0x3

    .line 42
    aput-object v3, v2, v7

    .line 43
    .line 44
    const v3, 0x7f120231

    .line 45
    .line 46
    .line 47
    invoke-virtual {v1, v3}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v3

    .line 51
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v3

    .line 55
    const/4 v8, 0x6

    .line 56
    aput-object v3, v2, v8

    .line 57
    .line 58
    const v3, 0x7f120241

    .line 59
    .line 60
    .line 61
    invoke-virtual {v1, v3}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v3

    .line 65
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v3

    .line 69
    const/4 v9, 0x4

    .line 70
    aput-object v3, v2, v9

    .line 71
    .line 72
    const v3, 0x7f12023f

    .line 73
    .line 74
    .line 75
    invoke-virtual {v1, v3}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object v3

    .line 79
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v3

    .line 83
    const/4 v10, 0x1

    .line 84
    aput-object v3, v2, v10

    .line 85
    .line 86
    const v3, 0x7f120331

    .line 87
    .line 88
    .line 89
    invoke-virtual {v1, v3}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v3

    .line 93
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v3

    .line 97
    const/4 v11, 0x5

    .line 98
    aput-object v3, v2, v11

    .line 99
    .line 100
    const v3, 0x7f120242

    .line 101
    .line 102
    .line 103
    invoke-virtual {v1, v3}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    .line 104
    .line 105
    .line 106
    move-result-object v3

    .line 107
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object v3

    .line 111
    const/4 v12, 0x7

    .line 112
    aput-object v3, v2, v12

    .line 113
    .line 114
    const v3, 0x7f12022b

    .line 115
    .line 116
    .line 117
    invoke-virtual {v1, v3}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object v3

    .line 121
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v3

    .line 125
    const/16 v13, 0x8

    .line 126
    .line 127
    aput-object v3, v2, v13

    .line 128
    .line 129
    const v3, 0x7f12030e

    .line 130
    .line 131
    .line 132
    invoke-virtual {v1, v3}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object v3

    .line 136
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object v3

    .line 140
    const/4 v4, 0x2

    .line 141
    aput-object v3, v2, v4

    const/4 v4, 0x0

    :goto_ds_j_str
    const/4 v5, 0x6

    if-ge v4, v5, :cond_ds_j_str_done

    const v5, 0x7f12091c

    add-int/2addr v5, v4

    invoke-virtual {v1, v5}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v5, v4, 0x9

    aput-object v3, v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_ds_j_str

    :cond_ds_j_str_done
    .line 142
    .line 143
    new-instance v3, Landroidx/appcompat/app/d$a;

    .line 144
    .line 145
    iget-object v14, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->n:Lcom/mxtech/videoplayer/a;

    .line 146
    .line 147
    invoke-direct {v3, v14}, Landroidx/appcompat/app/d$a;-><init>(Landroid/content/Context;)V

    .line 148
    .line 149
    .line 150
    const v14, 0x7f120305

    .line 151
    .line 152
    .line 153
    invoke-virtual {v3, v14}, Landroidx/appcompat/app/d$a;->k(I)V

    .line 154
    .line 155
    .line 156
    const v14, 0x7f1200fb

    .line 157
    .line 158
    .line 159
    const/4 v15, 0x0

    .line 160
    invoke-virtual {v3, v14, v15}, Landroidx/appcompat/app/d$a;->d(ILandroid/content/DialogInterface$OnClickListener;)V

    .line 161
    .line 162
    .line 163
    const v14, 0x7f12053b

    .line 164
    .line 165
    .line 166
    invoke-virtual {v3, v14, v0}, Landroidx/appcompat/app/d$a;->f(ILandroid/content/DialogInterface$OnClickListener;)V

    .line 167
    .line 168
    .line 169
    invoke-virtual {v3}, Landroidx/appcompat/app/d$a;->a()Landroidx/appcompat/app/d;

    .line 170
    .line 171
    .line 172
    move-result-object v3

    .line 173
    invoke-virtual {v3}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    .line 174
    .line 175
    .line 176
    move-result-object v14

    .line 177
    invoke-virtual {v3}, Landroid/app/Dialog;->getLayoutInflater()Landroid/view/LayoutInflater;

    .line 178
    .line 179
    .line 180
    move-result-object v12

    .line 181
    const v4, 0x7f0d0173

    .line 182
    .line 183
    .line 184
    invoke-virtual {v12, v4, v15}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 185
    .line 186
    .line 187
    move-result-object v4

    .line 188
    const v12, 0x102000a

    .line 189
    .line 190
    .line 191
    invoke-virtual {v4, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 192
    .line 193
    .line 194
    move-result-object v12

    .line 195
    check-cast v12, Landroid/widget/ListView;

    .line 196
    .line 197
    iput-object v12, v0, Lcom/mxtech/videoplayer/list/MediaListFragment$j;->d:Landroid/widget/ListView;

    .line 198
    .line 199
    const v15, 0x7f0a0274

    .line 200
    .line 201
    .line 202
    invoke-virtual {v4, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 203
    .line 204
    .line 205
    move-result-object v15

    .line 206
    check-cast v15, Landroid/widget/CheckBox;

    .line 207
    .line 208
    iput-object v15, v0, Lcom/mxtech/videoplayer/list/MediaListFragment$j;->e:Landroid/widget/CheckBox;

    .line 209
    .line 210
    sget-object v9, LXg0;->c:[I

    .line 211
    .line 212
    invoke-virtual {v14, v9}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    .line 213
    .line 214
    .line 215
    move-result-object v9

    .line 216
    const v8, 0x7f0d026d

    .line 217
    .line 218
    .line 219
    invoke-virtual {v9, v11, v8}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 220
    .line 221
    .line 222
    move-result v8

    .line 223
    invoke-virtual {v9}, Landroid/content/res/TypedArray;->recycle()V

    .line 224
    .line 225
    .line 226
    new-instance v9, Landroid/widget/ArrayAdapter;

    .line 227
    .line 228
    invoke-direct {v9, v14, v8, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 229
    .line 230
    .line 231
    invoke-virtual {v12, v9}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 232
    .line 233
    .line 234
    sget v2, LV90;->e:I

    .line 235
    .line 236
    and-int/2addr v2, v10

    .line 237
    if-eqz v2, :cond_0

    .line 238
    .line 239
    const/4 v2, 0x1

    .line 240
    goto :goto_0

    .line 241
    :cond_0
    const/4 v2, 0x0

    .line 242
    :goto_0
    invoke-virtual {v12, v6, v2}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    .line 243
    .line 244
    .line 245
    sget v2, LV90;->e:I

    .line 246
    .line 247
    and-int/2addr v2, v5

    .line 248
    if-eqz v2, :cond_1

    .line 249
    .line 250
    const/4 v2, 0x1

    .line 251
    goto :goto_1

    .line 252
    :cond_1
    const/4 v2, 0x0

    .line 253
    :goto_1
    invoke-virtual {v12, v7, v2}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    .line 254
    .line 255
    .line 256
    sget v2, LV90;->e:I

    .line 257
    .line 258
    and-int/2addr v2, v13

    .line 259
    if-eqz v2, :cond_2

    .line 260
    .line 261
    const/4 v2, 0x6

    .line 262
    const/4 v5, 0x1

    .line 263
    goto :goto_2

    .line 264
    :cond_2
    const/4 v2, 0x6

    .line 265
    const/4 v5, 0x0

    .line 266
    :goto_2
    invoke-virtual {v12, v2, v5}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    .line 267
    .line 268
    .line 269
    sget v2, LV90;->e:I

    .line 270
    .line 271
    and-int/lit8 v2, v2, 0x40

    .line 272
    .line 273
    if-eqz v2, :cond_3

    .line 274
    .line 275
    const/4 v2, 0x4

    .line 276
    const/4 v5, 0x1

    .line 277
    goto :goto_3

    .line 278
    :cond_3
    const/4 v2, 0x4

    .line 279
    const/4 v5, 0x0

    .line 280
    :goto_3
    invoke-virtual {v12, v2, v5}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    .line 281
    .line 282
    .line 283
    sget v2, LV90;->e:I

    .line 284
    .line 285
    and-int/lit16 v2, v2, 0x100

    .line 286
    .line 287
    if-eqz v2, :cond_4

    .line 288
    .line 289
    const/4 v2, 0x1

    .line 290
    goto :goto_4

    .line 291
    :cond_4
    const/4 v2, 0x0

    .line 292
    :goto_4
    invoke-virtual {v12, v10, v2}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    .line 293
    .line 294
    .line 295
    sget v2, LV90;->e:I

    .line 296
    .line 297
    and-int/lit16 v2, v2, 0x80

    .line 298
    .line 299
    if-eqz v2, :cond_5

    .line 300
    .line 301
    const/4 v2, 0x1

    .line 302
    goto :goto_5

    .line 303
    :cond_5
    const/4 v2, 0x0

    .line 304
    :goto_5
    invoke-virtual {v12, v11, v2}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    .line 305
    .line 306
    .line 307
    sget v2, LV90;->e:I

    .line 308
    .line 309
    const/4 v5, 0x2

    .line 310
    and-int/2addr v2, v5

    .line 311
    if-eqz v2, :cond_6

    .line 312
    .line 313
    const/4 v2, 0x7

    .line 314
    const/4 v5, 0x1

    .line 315
    goto :goto_6

    .line 316
    :cond_6
    const/4 v2, 0x7

    .line 317
    const/4 v5, 0x0

    .line 318
    :goto_6
    invoke-virtual {v12, v2, v5}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    .line 319
    .line 320
    .line 321
    sget v2, LV90;->e:I

    .line 322
    .line 323
    const/4 v5, 0x4

    .line 324
    and-int/2addr v2, v5

    .line 325
    if-eqz v2, :cond_7

    .line 326
    .line 327
    const/4 v2, 0x1

    .line 328
    goto :goto_7

    .line 329
    :cond_7
    const/4 v2, 0x0

    .line 330
    :goto_7
    invoke-virtual {v12, v13, v2}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    .line 331
    .line 332
    .line 333
    sget v2, LV90;->e:I

    .line 334
    .line 335
    and-int/lit8 v2, v2, 0x10

    .line 336
    .line 337
    if-eqz v2, :cond_8

    .line 338
    .line 339
    const/4 v2, 0x2

    .line 340
    const/4 v6, 0x1

    .line 341
    goto :goto_8

    .line 342
    :cond_8
    const/4 v2, 0x2

    .line 343
    :goto_8
    invoke-virtual {v12, v2, v6}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    const/4 v5, 0x0

    :goto_ds_j_chk
    const/4 v6, 0x6

    if-ge v5, v6, :cond_ds_j_chk_done

    const/16 v2, 0x200

    shl-int/2addr v2, v5

    sget v6, LV90;->e:I

    and-int/2addr v6, v2

    if-eqz v6, :cond_ds_j_unchk

    const/4 v6, 0x1

    goto :goto_ds_j_set

    :cond_ds_j_unchk
    const/4 v6, 0x0

    :goto_ds_j_set
    add-int/lit8 v7, v5, 0x9

    invoke-virtual {v12, v7, v6}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_ds_j_chk

    :cond_ds_j_chk_done
    .line 344
    .line 345
    .line 346
    sget-boolean v2, LV90;->f:Z

    .line 347
    .line 348
    if-eqz v2, :cond_9

    .line 349
    .line 350
    invoke-virtual {v15, v10}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 351
    .line 352
    .line 353
    :cond_9
    invoke-virtual {v15, v0}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 354
    .line 355
    .line 356
    invoke-virtual {v3, v4}, Landroidx/appcompat/app/d;->n(Landroid/view/View;)V

    .line 357
    .line 358
    .line 359
    iget-object v1, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->n:Lcom/mxtech/videoplayer/a;

    .line 360
    .line 361
    invoke-virtual {v1, v3}, LhV;->C0(Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 362
    .line 363
    .line 364
    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 1
    if-eqz p2, :cond_0

    .line 2
    .line 3
    const/4 p1, 0x0

    .line 4
    iget-object p2, p0, Lcom/mxtech/videoplayer/list/MediaListFragment$j;->d:Landroid/widget/ListView;

    .line 5
    .line 6
    const/4 v0, 0x1

    .line 7
    invoke-virtual {p2, p1, v0}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p2, v0, v0}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    .line 11
    .line 12
    .line 13
    :cond_0
    return-void
.end method

.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .line 1
    const/4 p1, -0x1

    .line 2
    if-ne p2, p1, :cond_7

    .line 3
    .line 4
    iget-object p1, p0, Lcom/mxtech/videoplayer/list/MediaListFragment$j;->d:Landroid/widget/ListView;

    .line 5
    .line 6
    invoke-virtual {p1}, Landroid/widget/AbsListView;->getCheckedItemPositions()Landroid/util/SparseBooleanArray;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    invoke-virtual {p1}, Landroid/util/SparseBooleanArray;->size()I

    .line 11
    .line 12
    .line 13
    move-result p2

    .line 14
    const/4 v0, 0x0

    .line 15
    const/4 v1, 0x0

    .line 16
    const/4 v2, 0x0

    .line 17
    :goto_0
    if-ge v1, p2, :cond_1

    .line 18
    .line 19
    invoke-virtual {p1, v1}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    .line 20
    .line 21
    .line 22
    move-result v3

    .line 23
    if-eqz v3, :cond_0

    .line 24
    .line 25
    invoke-virtual {p1, v1}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    .line 26
    .line 27
    .line 28
    move-result v3

    .line 29
    packed-switch v3, :pswitch_data_0

    .line 30
    .line 31
    .line 32
    goto :goto_1

    .line 33
    :pswitch_0
    or-int/lit8 v2, v2, 0x4

    .line 34
    .line 35
    goto :goto_1

    .line 36
    :pswitch_1
    or-int/lit8 v2, v2, 0x2

    .line 37
    .line 38
    goto :goto_1

    .line 39
    :pswitch_2
    or-int/lit8 v2, v2, 0x8

    .line 40
    .line 41
    goto :goto_1

    .line 42
    :pswitch_3
    or-int/lit16 v2, v2, 0x80

    .line 43
    .line 44
    goto :goto_1

    .line 45
    :pswitch_4
    or-int/lit8 v2, v2, 0x40

    .line 46
    .line 47
    goto :goto_1

    .line 48
    :pswitch_5
    or-int/lit8 v2, v2, 0x20

    .line 49
    .line 50
    goto :goto_1

    .line 51
    :pswitch_6
    or-int/lit8 v2, v2, 0x10

    .line 52
    .line 53
    goto :goto_1

    .line 54
    :pswitch_7
    or-int/lit16 v2, v2, 0x100

    .line 55
    .line 56
    goto :goto_1

    .line 57
    :pswitch_8
    or-int/lit8 v2, v2, 0x1

    goto :goto_1

    :pswitch_9
    or-int/lit16 v2, v2, 0x200

    goto :goto_1

    :pswitch_a
    or-int/lit16 v2, v2, 0x400

    goto :goto_1

    :pswitch_b
    or-int/lit16 v2, v2, 0x800

    goto :goto_1

    :pswitch_c
    or-int/lit16 v2, v2, 0x1000

    goto :goto_1

    :pswitch_d
    or-int/lit16 v2, v2, 0x2000

    goto :goto_1

    :pswitch_e
    or-int/lit16 v2, v2, 0x4000

    .line 58
    .line 59
    :cond_0
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_1
    sget p1, LV90;->e:I

    .line 63
    .line 64
    const/4 p2, 0x1

    .line 65
    if-eq p1, v2, :cond_2

    .line 66
    .line 67
    const/4 p1, 0x1

    .line 68
    goto :goto_2

    .line 69
    :cond_2
    const/4 p1, 0x0

    .line 70
    :goto_2
    iget-object v1, p0, Lcom/mxtech/videoplayer/list/MediaListFragment$j;->e:Landroid/widget/CheckBox;

    .line 71
    .line 72
    invoke-virtual {v1}, Landroid/widget/CompoundButton;->isChecked()Z

    .line 73
    .line 74
    .line 75
    move-result v1

    .line 76
    sget-boolean v3, LV90;->f:Z

    .line 77
    .line 78
    if-eq v1, v3, :cond_3

    .line 79
    .line 80
    const/4 v0, 0x1

    .line 81
    :cond_3
    if-nez p1, :cond_4

    .line 82
    .line 83
    if-eqz v0, :cond_7

    .line 84
    .line 85
    :cond_4
    sget-object v1, LlV;->A:LM90;

    .line 86
    .line 87
    iget-object v1, v1, LM90;->d:Landroid/content/SharedPreferences;

    .line 88
    .line 89
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 90
    .line 91
    .line 92
    move-result-object v1

    .line 93
    if-eqz p1, :cond_5

    .line 94
    .line 95
    sput v2, LV90;->e:I

    .line 96
    .line 97
    const-string p1, "list.fields.2"

    .line 98
    .line 99
    invoke-interface {v1, p1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 100
    .line 101
    .line 102
    :cond_5
    if-eqz v0, :cond_6

    .line 103
    .line 104
    sget-boolean p1, LV90;->f:Z

    .line 105
    .line 106
    xor-int/2addr p1, p2

    .line 107
    sput-boolean p1, LV90;->f:Z

    .line 108
    .line 109
    const-string p2, "list.draw_playtime_over_thumbnail"

    .line 110
    .line 111
    invoke-interface {v1, p2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 112
    .line 113
    .line 114
    :cond_6
    invoke-static {}, LV90;->b0()V

    .line 115
    .line 116
    .line 117
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 118
    .line 119
    .line 120
    :cond_7
    return-void

    .line 121
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_9
        :pswitch_a
        :pswitch_b
        :pswitch_c
        :pswitch_d
        :pswitch_e
    .end packed-switch
.end method
