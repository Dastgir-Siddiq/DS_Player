.class public final Lp90;
.super Lk90;
.source "OptionsMenuDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lp90$c;
    }
.end annotation


# instance fields
.field public A:Landroid/widget/TextView;

.field public B:Landroid/widget/TextView;

.field public final C:Lp90$c;

.field public q:Landroidx/recyclerview/widget/RecyclerView;

.field public final r:Ly90;

.field public t:LO30;

.field public x:Ljava/util/ArrayList;

.field public y:Z

.field public z:LG90;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1
    invoke-direct {p0, p1}, Lk90;-><init>(Landroid/content/Context;)V

    .line 2
    .line 3
    .line 4
    sget-boolean p1, LV90;->l:Z

    .line 5
    .line 6
    iput-boolean p1, p0, Lp90;->y:Z

    .line 7
    .line 8
    new-instance p1, Lp90$c;

    .line 9
    .line 10
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 11
    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    iput-boolean v0, p1, Lp90$c;->a:Z

    .line 15
    .line 16
    iput-boolean v0, p1, Lp90$c;->b:Z

    .line 17
    .line 18
    iput-object p1, p0, Lp90;->C:Lp90$c;

    .line 19
    .line 20
    new-instance p1, Ly90;

    .line 21
    .line 22
    invoke-direct {p1, p0}, Ly90;-><init>(Lp90;)V

    .line 23
    .line 24
    .line 25
    iput-object p1, p0, Lp90;->r:Ly90;

    .line 26
    .line 27
    iput-object p0, p0, Lk90;->k:Lp90;

    .line 28
    .line 29
    return-void
.end method


# virtual methods
.method public final c(Ln90;)V
    .locals 5

    .line 1
    iget-object v0, p0, Lp90;->r:Ly90;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    if-eqz p1, :cond_2

    .line 7
    .line 8
    iget-object v1, p1, Ln90;->b:Ljava/lang/String;

    .line 9
    .line 10
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-eqz v1, :cond_0

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    iget-object v1, v0, Ly90;->c:Ljava/util/HashMap;

    .line 18
    .line 19
    if-nez v1, :cond_1

    .line 20
    .line 21
    new-instance v1, Ljava/util/HashMap;

    .line 22
    .line 23
    const/4 v2, 0x7

    .line 24
    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    .line 25
    .line 26
    .line 27
    iput-object v1, v0, Ly90;->c:Ljava/util/HashMap;

    .line 28
    .line 29
    :cond_1
    iget-object v0, v0, Ly90;->c:Ljava/util/HashMap;

    .line 30
    .line 31
    iget-object v1, p1, Ln90;->b:Ljava/lang/String;

    .line 32
    .line 33
    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    :cond_2
    :goto_0
    iget-object v0, p1, Ln90;->b:Ljava/lang/String;

    .line 37
    .line 38
    const-string v1, "grid"

    .line 39
    .line 40
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    if-eqz v0, :cond_9

    .line 45
    .line 46
    iget-object v0, p1, Ln90;->c:Ljava/util/List;

    .line 47
    .line 48
    invoke-static {v0}, LDN0;->u(Ljava/util/Collection;)Z

    .line 49
    .line 50
    .line 51
    move-result v0

    .line 52
    if-nez v0, :cond_9

    .line 53
    .line 54
    iget-object p1, p1, Ln90;->c:Ljava/util/List;

    .line 55
    .line 56
    const/4 v0, 0x0

    .line 57
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object p1

    .line 61
    check-cast p1, Ljava/lang/Integer;

    .line 62
    .line 63
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 64
    .line 65
    .line 66
    move-result p1

    .line 67
    const/4 v1, 0x1

    .line 68
    if-ne p1, v1, :cond_3

    .line 69
    .line 70
    const/4 v0, 0x1

    .line 71
    :cond_3
    iput-boolean v0, p0, Lp90;->y:Z

    .line 72
    .line 73
    const/4 p1, 0x2

    .line 74
    :goto_1
    iget-object v0, p0, Lp90;->x:Ljava/util/ArrayList;

    .line 75
    .line 76
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 77
    .line 78
    .line 79
    move-result v0

    .line 80
    if-ge p1, v0, :cond_5

    .line 81
    .line 82
    iget-object v0, p0, Lp90;->x:Ljava/util/ArrayList;

    .line 83
    .line 84
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    check-cast v0, Lm90;

    .line 89
    .line 90
    instance-of v1, v0, Lw90;

    .line 91
    .line 92
    if-nez v1, :cond_4

    .line 93
    .line 94
    add-int/lit8 p1, p1, 0x1

    .line 95
    .line 96
    goto :goto_1

    .line 97
    :cond_4
    check-cast v0, Lw90;

    .line 98
    .line 99
    iget-boolean p1, p0, Lp90;->y:Z

    .line 100
    .line 101
    iput-boolean p1, v0, Lw90;->h:Z

    .line 102
    .line 103
    :cond_5
    const/4 p1, 0x3

    .line 104
    :goto_2
    iget-object v0, p0, Lp90;->x:Ljava/util/ArrayList;

    .line 105
    .line 106
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 107
    .line 108
    .line 109
    move-result v0

    .line 110
    if-ge p1, v0, :cond_9

    .line 111
    .line 112
    iget-object v0, p0, Lp90;->x:Ljava/util/ArrayList;

    .line 113
    .line 114
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-result-object v0

    .line 118
    check-cast v0, Lm90;

    .line 119
    .line 120
    instance-of v1, v0, Lf90;

    .line 121
    .line 122
    if-nez v1, :cond_6

    .line 123
    .line 124
    goto :goto_3

    .line 125
    :cond_6
    add-int/lit8 v1, p1, -0x1

    .line 126
    .line 127
    check-cast v0, Lf90;

    .line 128
    .line 129
    iget-object v0, v0, Lf90;->i:Ljava/util/ArrayList;

    .line 130
    .line 131
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 132
    .line 133
    .line 134
    move-result-object v0

    .line 135
    :cond_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 136
    .line 137
    .line 138
    move-result v2

    .line 139
    if-eqz v2, :cond_8

    .line 140
    .line 141
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 142
    .line 143
    .line 144
    move-result-object v2

    .line 145
    check-cast v2, LC90;

    .line 146
    .line 147
    iget-object v3, v2, LC90;->g:Ljava/lang/String;

    .line 148
    .line 149
    const-string v4, "list.draw_playtime_over_thumbnail"

    .line 150
    .line 151
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 152
    .line 153
    .line 154
    move-result v3

    .line 155
    if-eqz v3, :cond_7

    .line 156
    .line 157
    iget-boolean v0, p0, Lp90;->y:Z

    .line 158
    .line 159
    iput-boolean v0, v2, LC90;->f:Z

    .line 160
    .line 161
    iget-object v0, p0, Lp90;->q:Landroidx/recyclerview/widget/RecyclerView;

    .line 162
    .line 163
    new-instance v2, Lq90;

    .line 164
    .line 165
    invoke-direct {v2, p0, v1}, Lq90;-><init>(Lp90;I)V

    .line 166
    .line 167
    .line 168
    invoke-virtual {v0, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 169
    .line 170
    .line 171
    :cond_8
    :goto_3
    add-int/lit8 p1, p1, 0x1

    .line 172
    .line 173
    goto :goto_2

    .line 174
    :cond_9
    return-void
.end method

.method public final d(I)V
    .locals 9

    .line 1
    iget-object v0, p0, Lp90;->q:Landroidx/recyclerview/widget/RecyclerView;

    .line 2
    .line 3
    const/4 v1, 0x7

    .line 4
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setItemViewCacheSize(I)V

    .line 5
    .line 6
    .line 7
    new-instance v0, LO30;

    .line 8
    .line 9
    invoke-direct {v0}, LO30;-><init>()V

    .line 10
    .line 11
    .line 12
    iput-object v0, p0, Lp90;->t:LO30;

    .line 13
    .line 14
    new-instance v0, LG90;

    .line 15
    .line 16
    invoke-direct {v0, p0, p1}, LG90;-><init>(Lp90;I)V

    .line 17
    .line 18
    .line 19
    iput-object v0, p0, Lp90;->z:LG90;

    .line 20
    .line 21
    iget-object v1, p0, Lp90;->t:LO30;

    .line 22
    .line 23
    const-class v2, LJ90;

    .line 24
    .line 25
    invoke-virtual {v1, v2, v0}, LO30;->u(Ljava/lang/Class;LTN;)V

    .line 26
    .line 27
    .line 28
    iget-object v0, p0, Lp90;->t:LO30;

    .line 29
    .line 30
    new-instance v1, Ls90;

    .line 31
    .line 32
    iget-object v2, p0, Lp90;->C:Lp90$c;

    .line 33
    .line 34
    invoke-direct {v1, p0, v2}, Ls90;-><init>(Lp90;Lp90$c;)V

    .line 35
    .line 36
    .line 37
    const-class v3, Lw90;

    .line 38
    .line 39
    invoke-virtual {v0, v3, v1}, LO30;->u(Ljava/lang/Class;LTN;)V

    .line 40
    .line 41
    .line 42
    iget-object v0, p0, Lp90;->t:LO30;

    .line 43
    .line 44
    new-instance v1, Le90;

    .line 45
    .line 46
    new-instance v3, Lp90$a;

    .line 47
    .line 48
    invoke-direct {v3, p0}, Lp90$a;-><init>(Lp90;)V

    .line 49
    .line 50
    .line 51
    invoke-direct {v1, p0, v3, v2}, Le90;-><init>(Lp90;Lp90$a;Lp90$c;)V

    .line 52
    .line 53
    .line 54
    const-class v2, Lf90;

    .line 55
    .line 56
    invoke-virtual {v0, v2, v1}, LO30;->u(Ljava/lang/Class;LTN;)V

    .line 57
    .line 58
    .line 59
    :goto_0
    iget-object v0, p0, Lp90;->q:Landroidx/recyclerview/widget/RecyclerView;

    .line 60
    .line 61
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getItemDecorationCount()I

    .line 62
    .line 63
    .line 64
    move-result v0

    .line 65
    if-lez v0, :cond_0

    .line 66
    .line 67
    iget-object v0, p0, Lp90;->q:Landroidx/recyclerview/widget/RecyclerView;

    .line 68
    .line 69
    const/4 v1, 0x0

    .line 70
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->c0(I)V

    .line 71
    .line 72
    .line 73
    goto :goto_0

    .line 74
    :cond_0
    const/4 v0, 0x1

    .line 75
    if-ne p1, v0, :cond_1

    .line 76
    .line 77
    new-instance p1, Lx90;

    .line 78
    .line 79
    const/4 v1, 0x2

    .line 80
    const/4 v2, 0x3

    .line 81
    const/4 v3, 0x4

    .line 82
    filled-new-array {v1, v2, v3}, [I

    .line 83
    .line 84
    .line 85
    move-result-object v3

    .line 86
    invoke-static {}, LTq0;->b()LTq0;

    .line 87
    .line 88
    .line 89
    move-result-object v4

    .line 90
    invoke-virtual {v4}, LTq0;->d()LnL;

    .line 91
    .line 92
    .line 93
    move-result-object v4

    .line 94
    iget-object v5, p0, Lk90;->p:Landroid/content/Context;

    .line 95
    .line 96
    const v6, 0x7f0600e9

    .line 97
    .line 98
    .line 99
    invoke-interface {v4, v5, v6}, LnL;->i(Landroid/content/Context;I)I

    .line 100
    .line 101
    .line 102
    move-result v4

    .line 103
    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 104
    .line 105
    .line 106
    move-result-object v6

    .line 107
    const v7, 0x7f070331

    .line 108
    .line 109
    .line 110
    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 111
    .line 112
    .line 113
    move-result v6

    .line 114
    int-to-float v6, v6

    .line 115
    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 116
    .line 117
    .line 118
    move-result-object v7

    .line 119
    const v8, 0x7f070374

    .line 120
    .line 121
    .line 122
    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 123
    .line 124
    .line 125
    move-result v7

    .line 126
    filled-new-array {v0, v1, v2}, [I

    .line 127
    .line 128
    .line 129
    move-result-object v0

    .line 130
    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 131
    .line 132
    .line 133
    move-result-object v1

    .line 134
    const v2, 0x7f070348

    .line 135
    .line 136
    .line 137
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 138
    .line 139
    .line 140
    move-result v8

    .line 141
    move-object v1, p1

    .line 142
    move-object v2, v3

    .line 143
    move v3, v4

    .line 144
    move v4, v6

    .line 145
    move v5, v7

    .line 146
    move-object v6, v0

    .line 147
    move v7, v8

    .line 148
    invoke-direct/range {v1 .. v7}, Lx90;-><init>([IIFI[II)V

    .line 149
    .line 150
    .line 151
    iget-object v0, p0, Lp90;->q:Landroidx/recyclerview/widget/RecyclerView;

    .line 152
    .line 153
    const/4 v1, -0x1

    .line 154
    invoke-virtual {v0, p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->g(Landroidx/recyclerview/widget/RecyclerView$l;I)V

    .line 155
    .line 156
    .line 157
    :cond_1
    iget-object p1, p0, Lp90;->q:Landroidx/recyclerview/widget/RecyclerView;

    .line 158
    .line 159
    iget-object v0, p0, Lp90;->t:LO30;

    .line 160
    .line 161
    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$e;)V

    .line 162
    .line 163
    .line 164
    return-void
.end method

.method public final e(I)V
    .locals 3

    .line 1
    const/4 v0, 0x1

    .line 2
    if-ne p1, v0, :cond_0

    .line 3
    .line 4
    new-instance p1, Landroidx/recyclerview/widget/GridLayoutManager;

    .line 5
    .line 6
    const/4 v0, 0x5

    .line 7
    const/4 v1, 0x0

    .line 8
    invoke-direct {p1, v0, v1}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(II)V

    .line 9
    .line 10
    .line 11
    new-instance v0, Lp90$b;

    .line 12
    .line 13
    invoke-direct {v0, p0}, Lp90$b;-><init>(Lp90;)V

    .line 14
    .line 15
    .line 16
    iput-object v0, p1, Landroidx/recyclerview/widget/GridLayoutManager;->Z:Landroidx/recyclerview/widget/GridLayoutManager$b;

    .line 17
    .line 18
    iget-object v0, p0, Lp90;->q:Landroidx/recyclerview/widget/RecyclerView;

    .line 19
    .line 20
    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$m;)V

    .line 21
    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    new-instance p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 25
    .line 26
    invoke-direct {p1, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(I)V

    .line 27
    .line 28
    .line 29
    iget-object v0, p0, Lp90;->q:Landroidx/recyclerview/widget/RecyclerView;

    .line 30
    .line 31
    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$m;)V

    .line 32
    .line 33
    .line 34
    :goto_0
    new-instance p1, Ljava/util/ArrayList;

    .line 35
    .line 36
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 37
    .line 38
    .line 39
    iget-object v0, p0, Lp90;->x:Ljava/util/ArrayList;

    .line 40
    .line 41
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    :cond_1
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 46
    .line 47
    .line 48
    move-result v1

    .line 49
    if-eqz v1, :cond_2

    .line 50
    .line 51
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v1

    .line 55
    check-cast v1, Lm90;

    .line 56
    .line 57
    instance-of v2, v1, LJ90;

    .line 58
    .line 59
    if-eqz v2, :cond_1

    .line 60
    .line 61
    check-cast v1, LJ90;

    .line 62
    .line 63
    iget-object v1, v1, LJ90;->i:Ljava/util/ArrayList;

    .line 64
    .line 65
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 66
    .line 67
    .line 68
    goto :goto_1

    .line 69
    :cond_2
    iget-object v0, p0, Lp90;->z:LG90;

    .line 70
    .line 71
    iput-object p1, v0, LG90;->c:Ljava/util/ArrayList;

    .line 72
    .line 73
    iget-object p1, p0, Lp90;->t:LO30;

    .line 74
    .line 75
    iget-object v0, p0, Lp90;->x:Ljava/util/ArrayList;

    .line 76
    .line 77
    iput-object v0, p1, LO30;->c:Ljava/util/List;

    .line 78
    .line 79
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$e;->e()V

    .line 80
    .line 81
    .line 82
    return-void
.end method

.method public final onClick(Landroid/view/View;)V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getId()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const v2, 0x7f0a08ee

    .line 8
    .line 9
    .line 10
    if-ne v1, v2, :cond_30

    .line 11
    .line 12
    iget-object v1, v0, Lp90;->r:Ly90;

    .line 13
    .line 14
    iget-object v2, v1, Ly90;->c:Ljava/util/HashMap;

    .line 15
    .line 16
    const/4 v3, 0x0

    .line 17
    if-eqz v2, :cond_2d

    .line 18
    .line 19
    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    .line 20
    .line 21
    .line 22
    move-result v2

    .line 23
    if-lez v2, :cond_2d

    .line 24
    .line 25
    iget-object v2, v1, Ly90;->c:Ljava/util/HashMap;

    .line 26
    .line 27
    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    .line 32
    .line 33
    .line 34
    move-result v4

    .line 35
    if-eqz v4, :cond_0

    .line 36
    .line 37
    goto/16 :goto_11

    .line 38
    .line 39
    :cond_0
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 44
    .line 45
    .line 46
    move-result v4

    .line 47
    const/4 v5, 0x1

    .line 48
    if-eqz v4, :cond_29

    .line 49
    .line 50
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v4

    .line 54
    check-cast v4, Ljava/lang/String;

    .line 55
    .line 56
    iget-object v6, v1, Ly90;->c:Ljava/util/HashMap;

    .line 57
    .line 58
    invoke-virtual {v6, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object v6

    .line 62
    check-cast v6, Ln90;

    .line 63
    .line 64
    if-nez v6, :cond_1

    .line 65
    .line 66
    goto :goto_0

    .line 67
    :cond_1
    iget-boolean v7, v6, Ln90;->a:Z

    .line 68
    .line 69
    if-nez v7, :cond_2

    .line 70
    .line 71
    goto :goto_0

    .line 72
    :cond_2
    iget-object v7, v6, Ln90;->d:LF90;

    .line 73
    .line 74
    sget-object v8, LF90;->d:LF90;

    .line 75
    .line 76
    const/16 v9, 0x10

    .line 77
    .line 78
    const/16 v10, 0x20

    .line 79
    .line 80
    const/16 v11, 0x40

    .line 81
    .line 82
    const/16 v12, 0x8

    .line 83
    .line 84
    const/4 v13, 0x4

    .line 85
    const/4 v14, 0x2

    .line 86
    const-string v15, "list.fields.2"

    .line 87
    .line 88
    if-ne v7, v8, :cond_13

    .line 89
    .line 90
    const-string v7, "list.sorts"

    .line 91
    .line 92
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 93
    .line 94
    .line 95
    move-result v7

    .line 96
    const/4 v8, 0x3

    .line 97
    if-eqz v7, :cond_b

    .line 98
    .line 99
    iget-object v4, v6, Ln90;->c:Ljava/util/List;

    .line 100
    .line 101
    invoke-static {v4}, LDN0;->u(Ljava/util/Collection;)Z

    .line 102
    .line 103
    .line 104
    move-result v6

    .line 105
    if-nez v6, :cond_28

    .line 106
    .line 107
    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object v4

    .line 111
    check-cast v4, Ljava/lang/Integer;

    .line 112
    .line 113
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 114
    .line 115
    .line 116
    move-result v4

    .line 117
    sget v6, LV90;->e:I

    .line 118
    .line 119
    if-eq v4, v9, :cond_5

    .line 120
    .line 121
    if-eq v4, v10, :cond_4

    .line 122
    .line 123
    if-eq v4, v11, :cond_3

    .line 124
    .line 125
    packed-switch v4, :pswitch_data_0

    .line 126
    .line 127
    .line 128
    goto/16 :goto_10

    .line 129
    .line 130
    :pswitch_0
    invoke-static {v12}, LV90;->n(I)[I

    .line 131
    .line 132
    .line 133
    move-result-object v7

    .line 134
    or-int/lit8 v6, v6, 0x8

    .line 135
    .line 136
    goto :goto_1

    .line 137
    :pswitch_1
    const/4 v7, 0x7

    .line 138
    invoke-static {v7}, LV90;->n(I)[I

    .line 139
    .line 140
    .line 141
    move-result-object v7

    .line 142
    goto :goto_1

    .line 143
    :pswitch_2
    const/4 v7, 0x6

    .line 144
    invoke-static {v7}, LV90;->n(I)[I

    .line 145
    .line 146
    .line 147
    move-result-object v7

    .line 148
    or-int/lit8 v6, v6, 0x20

    .line 149
    .line 150
    goto :goto_1

    .line 151
    :pswitch_3
    const/4 v7, 0x5

    .line 152
    invoke-static {v7}, LV90;->n(I)[I

    .line 153
    .line 154
    .line 155
    move-result-object v7

    .line 156
    or-int/lit8 v6, v6, 0x10

    .line 157
    .line 158
    goto :goto_1

    .line 159
    :pswitch_4
    invoke-static {v13}, LV90;->n(I)[I

    .line 160
    .line 161
    .line 162
    move-result-object v7

    .line 163
    or-int/lit8 v6, v6, 0x4

    .line 164
    .line 165
    goto :goto_1

    .line 166
    :pswitch_5
    invoke-static {v8}, LV90;->n(I)[I

    .line 167
    .line 168
    .line 169
    move-result-object v7

    .line 170
    or-int/lit8 v6, v6, 0x2

    .line 171
    .line 172
    goto :goto_1

    .line 173
    :pswitch_6
    invoke-static {v14}, LV90;->n(I)[I

    .line 174
    .line 175
    .line 176
    move-result-object v7

    .line 177
    goto :goto_1

    .line 178
    :cond_3
    invoke-static {v11}, LV90;->n(I)[I

    .line 179
    .line 180
    .line 181
    move-result-object v7

    .line 182
    or-int/lit16 v6, v6, 0x100

    .line 183
    .line 184
    goto :goto_1

    .line 185
    :cond_4
    invoke-static {v10}, LV90;->n(I)[I

    .line 186
    .line 187
    .line 188
    move-result-object v7

    .line 189
    or-int/lit16 v6, v6, 0x80

    .line 190
    .line 191
    goto :goto_1

    .line 192
    :cond_5
    invoke-static {v9}, LV90;->n(I)[I

    .line 193
    .line 194
    .line 195
    move-result-object v7

    .line 196
    or-int/lit8 v6, v6, 0x40

    .line 197
    .line 198
    :goto_1
    sget v8, LV90;->e:I

    .line 199
    .line 200
    if-eq v6, v8, :cond_6

    .line 201
    .line 202
    sput v6, LV90;->e:I

    .line 203
    .line 204
    invoke-static {}, LV90;->b0()V

    .line 205
    .line 206
    .line 207
    iget-object v8, v1, Ly90;->d:Landroid/content/SharedPreferences$Editor;

    .line 208
    .line 209
    invoke-interface {v8, v15, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 210
    .line 211
    .line 212
    :cond_6
    invoke-static {}, LD90;->b()I

    .line 213
    .line 214
    .line 215
    move-result v6

    .line 216
    if-eq v4, v6, :cond_7

    .line 217
    .line 218
    goto :goto_3

    .line 219
    :cond_7
    sget-object v6, LD90;->d:Ljava/lang/String;

    .line 220
    .line 221
    sget-object v8, LD90;->c:LE90;

    .line 222
    .line 223
    iget v8, v8, LE90;->c:I

    .line 224
    .line 225
    if-ne v8, v5, :cond_8

    .line 226
    .line 227
    const-string v8, "Descending"

    .line 228
    .line 229
    goto :goto_2

    .line 230
    :cond_8
    const-string v8, "Ascending"

    .line 231
    .line 232
    :goto_2
    invoke-static {v6, v8}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    .line 233
    .line 234
    .line 235
    move-result v6

    .line 236
    xor-int/2addr v5, v6

    .line 237
    :goto_3
    if-eqz v5, :cond_9

    .line 238
    .line 239
    invoke-static {v4}, LD90;->c(I)Landroid/util/Pair;

    .line 240
    .line 241
    .line 242
    move-result-object v4

    .line 243
    iget-object v5, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 244
    .line 245
    check-cast v5, Ljava/lang/String;

    .line 246
    .line 247
    iget-object v4, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 248
    .line 249
    check-cast v4, Ljava/lang/String;

    .line 250
    .line 251
    new-instance v6, Ldt0;

    .line 252
    .line 253
    sget-object v8, Lay0;->b:Lay0$a;

    .line 254
    .line 255
    const-string v9, "sortOptionClicked"

    .line 256
    .line 257
    invoke-direct {v6, v9, v8}, Ldt0;-><init>(Ljava/lang/String;Ley0;)V

    .line 258
    .line 259
    .line 260
    iget-object v8, v6, Ldt0;->b:Ljava/util/HashMap;

    .line 261
    .line 262
    const-string v9, "sortType"

    .line 263
    .line 264
    invoke-virtual {v8, v9, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    .line 266
    .line 267
    const-string v5, "orderType"

    .line 268
    .line 269
    invoke-virtual {v8, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    .line 271
    .line 272
    invoke-static {v6}, Lfy0;->d(Ldt0;)V

    .line 273
    .line 274
    .line 275
    :cond_9
    iget-object v4, v1, Ly90;->d:Landroid/content/SharedPreferences$Editor;

    .line 276
    .line 277
    sget-object v5, LD90;->a:Ljava/util/ArrayList;

    .line 278
    .line 279
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 280
    .line 281
    .line 282
    move-result-object v5

    .line 283
    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 284
    .line 285
    .line 286
    move-result v6

    .line 287
    if-eqz v6, :cond_a

    .line 288
    .line 289
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 290
    .line 291
    .line 292
    move-result-object v6

    .line 293
    check-cast v6, LE90;

    .line 294
    .line 295
    iget-object v8, v6, LE90;->b:Ljava/lang/String;

    .line 296
    .line 297
    iget v6, v6, LE90;->c:I

    .line 298
    .line 299
    invoke-interface {v4, v8, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 300
    .line 301
    .line 302
    goto :goto_4

    .line 303
    :cond_a
    iget-object v4, v1, Ly90;->d:Landroid/content/SharedPreferences$Editor;

    .line 304
    .line 305
    invoke-static {v7, v4}, LV90;->c([ILandroid/content/SharedPreferences$Editor;)V

    .line 306
    .line 307
    .line 308
    goto/16 :goto_10

    .line 309
    .line 310
    :cond_b
    const-string v7, "grid"

    .line 311
    .line 312
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 313
    .line 314
    .line 315
    move-result v9

    .line 316
    if-eqz v9, :cond_f

    .line 317
    .line 318
    iget-object v4, v6, Ln90;->c:Ljava/util/List;

    .line 319
    .line 320
    invoke-static {v4}, LDN0;->u(Ljava/util/Collection;)Z

    .line 321
    .line 322
    .line 323
    move-result v6

    .line 324
    if-nez v6, :cond_28

    .line 325
    .line 326
    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 327
    .line 328
    .line 329
    move-result-object v4

    .line 330
    check-cast v4, Ljava/lang/Integer;

    .line 331
    .line 332
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 333
    .line 334
    .line 335
    move-result v6

    .line 336
    if-ne v6, v5, :cond_c

    .line 337
    .line 338
    const/4 v6, 0x1

    .line 339
    goto :goto_5

    .line 340
    :cond_c
    const/4 v6, 0x0

    .line 341
    :goto_5
    sput-boolean v6, LV90;->l:Z

    .line 342
    .line 343
    iget-object v6, v1, Ly90;->d:Landroid/content/SharedPreferences$Editor;

    .line 344
    .line 345
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 346
    .line 347
    .line 348
    move-result v4

    .line 349
    if-ne v4, v5, :cond_d

    .line 350
    .line 351
    goto :goto_6

    .line 352
    :cond_d
    const/4 v5, 0x0

    .line 353
    :goto_6
    invoke-interface {v6, v7, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 354
    .line 355
    .line 356
    sget-boolean v4, LV90;->l:Z

    .line 357
    .line 358
    if-eqz v4, :cond_e

    .line 359
    .line 360
    goto :goto_7

    .line 361
    :cond_e
    const-string v7, "list"

    .line 362
    .line 363
    :goto_7
    invoke-static {v7}, Lay0;->i(Ljava/lang/String;)V

    .line 364
    .line 365
    .line 366
    goto/16 :goto_10

    .line 367
    .line 368
    :cond_f
    const-string v7, "list.view"

    .line 369
    .line 370
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 371
    .line 372
    .line 373
    move-result v4

    .line 374
    if-eqz v4, :cond_28

    .line 375
    .line 376
    iget-object v4, v6, Ln90;->c:Ljava/util/List;

    .line 377
    .line 378
    invoke-static {v4}, LDN0;->u(Ljava/util/Collection;)Z

    .line 379
    .line 380
    .line 381
    move-result v6

    .line 382
    if-nez v6, :cond_28

    .line 383
    .line 384
    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 385
    .line 386
    .line 387
    move-result-object v4

    .line 388
    check-cast v4, Ljava/lang/Integer;

    .line 389
    .line 390
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 391
    .line 392
    .line 393
    move-result v6

    .line 394
    sput v6, LV90;->h:I

    .line 395
    .line 396
    iget-object v6, v1, Ly90;->d:Landroid/content/SharedPreferences$Editor;

    .line 397
    .line 398
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 399
    .line 400
    .line 401
    move-result v4

    .line 402
    invoke-interface {v6, v7, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 403
    .line 404
    .line 405
    sget v4, LV90;->h:I

    .line 406
    .line 407
    if-eqz v4, :cond_12

    .line 408
    .line 409
    if-eq v4, v5, :cond_11

    .line 410
    .line 411
    if-eq v4, v8, :cond_10

    .line 412
    .line 413
    const-string v4, "unknown"

    .line 414
    .line 415
    goto :goto_8

    .line 416
    :cond_10
    const-string v4, "folders"

    .line 417
    .line 418
    goto :goto_8

    .line 419
    :cond_11
    const-string v4, "allFolders"

    .line 420
    .line 421
    goto :goto_8

    .line 422
    :cond_12
    const-string v4, "files"

    .line 423
    .line 424
    :goto_8
    invoke-static {v4}, Lay0;->i(Ljava/lang/String;)V

    .line 425
    .line 426
    .line 427
    goto/16 :goto_10

    .line 428
    .line 429
    :cond_13
    sget-object v8, LF90;->e:LF90;

    .line 430
    .line 431
    if-ne v7, v8, :cond_1f

    .line 432
    .line 433
    iget-object v4, v6, Ln90;->c:Ljava/util/List;

    .line 434
    .line 435
    invoke-static {v4}, LDN0;->u(Ljava/util/Collection;)Z

    .line 436
    .line 437
    .line 438
    move-result v6

    .line 439
    if-nez v6, :cond_1d

    .line 440
    .line 441
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 442
    .line 443
    .line 444
    move-result v6

    .line 445
    const/4 v7, 0x0

    .line 446
    const/4 v8, 0x0

    .line 447
    :goto_9
    if-ge v7, v6, :cond_1e

    .line 448
    .line 449
    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 450
    .line 451
    .line 452
    move-result-object v16

    .line 453
    check-cast v16, Ljava/lang/Integer;

    .line 454
    .line 455
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    .line 456
    .line 457
    .line 458
    move-result v3

    invoke-static {v8, v3}, Lcom/ds/player/MkvMediaHelper;->accumulateFieldBit(II)I

    move-result v8

    .line 509
    .line 510
    add-int/lit8 v7, v7, 0x1

    .line 509
    .line 510
    const/4 v3, 0x0

    .line 511
    const/16 v9, 0x10

    .line 512
    .line 513
    goto :goto_9

    .line 514
    :cond_1d
    const/4 v8, 0x0

    .line 515
    :cond_1e
    sget v3, LV90;->e:I

    .line 516
    .line 517
    if-eq v3, v8, :cond_28

    .line 518
    .line 519
    sput v8, LV90;->e:I

    .line 520
    .line 521
    iget-object v3, v1, Ly90;->d:Landroid/content/SharedPreferences$Editor;

    .line 522
    .line 523
    invoke-interface {v3, v15, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 524
    .line 525
    .line 526
    invoke-static {}, LV90;->b0()V

    .line 527
    .line 528
    .line 529
    goto :goto_10

    .line 530
    :cond_1f
    sget-object v3, LF90;->k:LF90;

    .line 531
    .line 532
    if-ne v7, v3, :cond_28

    .line 533
    .line 534
    iget-object v3, v6, Ln90;->c:Ljava/util/List;

    .line 535
    .line 536
    invoke-static {v3}, LDN0;->u(Ljava/util/Collection;)Z

    .line 537
    .line 538
    .line 539
    move-result v6

    .line 540
    if-eqz v6, :cond_20

    .line 541
    .line 542
    goto :goto_10

    .line 543
    :cond_20
    const/4 v6, 0x0

    .line 544
    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 545
    .line 546
    .line 547
    move-result-object v3

    .line 548
    check-cast v3, Ljava/lang/Integer;

    .line 549
    .line 550
    const-string v6, "list.draw_playtime_over_thumbnail"

    .line 551
    .line 552
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 553
    .line 554
    .line 555
    move-result v6

    .line 556
    if-eqz v6, :cond_22

    .line 557
    .line 558
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 559
    .line 560
    .line 561
    move-result v6

    .line 562
    if-ne v6, v5, :cond_21

    .line 563
    .line 564
    const/4 v6, 0x1

    .line 565
    goto :goto_b

    .line 566
    :cond_21
    const/4 v6, 0x0

    .line 567
    :goto_b
    sput-boolean v6, LV90;->f:Z

    .line 568
    .line 569
    invoke-static {}, LV90;->b0()V

    .line 570
    .line 571
    .line 572
    goto :goto_e

    .line 573
    :cond_22
    const-string v6, "show_hidden"

    .line 574
    .line 575
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 576
    .line 577
    .line 578
    move-result v6

    .line 579
    if-eqz v6, :cond_24

    .line 580
    .line 581
    iput-boolean v5, v1, Ly90;->e:Z

    .line 582
    .line 583
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 584
    .line 585
    .line 586
    move-result v6

    .line 587
    if-ne v6, v5, :cond_23

    .line 588
    .line 589
    const/4 v6, 0x1

    .line 590
    goto :goto_c

    .line 591
    :cond_23
    const/4 v6, 0x0

    .line 592
    :goto_c
    sput-boolean v6, LV90;->w0:Z

    .line 593
    .line 594
    goto :goto_e

    .line 595
    :cond_24
    const-string v6, "respect_nomedia"

    .line 596
    .line 597
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 598
    .line 599
    .line 600
    move-result v6

    .line 601
    if-eqz v6, :cond_26

    .line 602
    .line 603
    iput-boolean v5, v1, Ly90;->f:Z

    .line 604
    .line 605
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 606
    .line 607
    .line 608
    move-result v6

    .line 609
    if-ne v6, v5, :cond_25

    .line 610
    .line 611
    const/4 v6, 0x1

    .line 612
    goto :goto_d

    .line 613
    :cond_25
    const/4 v6, 0x0

    .line 614
    :goto_d
    sput-boolean v6, LV90;->v0:Z

    .line 615
    .line 616
    :cond_26
    :goto_e
    iget-object v6, v1, Ly90;->d:Landroid/content/SharedPreferences$Editor;

    .line 617
    .line 618
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 619
    .line 620
    .line 621
    move-result v3

    .line 622
    if-ne v3, v5, :cond_27

    .line 623
    .line 624
    goto :goto_f

    .line 625
    :cond_27
    const/4 v5, 0x0

    .line 626
    :goto_f
    invoke-interface {v6, v4, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 627
    .line 628
    .line 629
    :cond_28
    :goto_10
    const/4 v3, 0x0

    .line 630
    goto/16 :goto_0

    .line 631
    .line 632
    :cond_29
    iget-object v2, v1, Ly90;->d:Landroid/content/SharedPreferences$Editor;

    .line 633
    .line 634
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 635
    .line 636
    .line 637
    sget-object v2, LlV;->A:LM90;

    .line 638
    .line 639
    iget-object v2, v2, LM90;->d:Landroid/content/SharedPreferences;

    .line 640
    .line 641
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 642
    .line 643
    .line 644
    move-result-object v2

    .line 645
    iput-object v2, v1, Ly90;->d:Landroid/content/SharedPreferences$Editor;

    .line 646
    .line 647
    const/4 v2, 0x0

    .line 648
    iput-boolean v2, v1, Ly90;->g:Z

    .line 649
    .line 650
    iget-boolean v2, v1, Ly90;->e:Z

    .line 651
    .line 652
    if-eqz v2, :cond_2b

    .line 653
    .line 654
    iget-boolean v3, v1, Ly90;->f:Z

    .line 655
    .line 656
    if-eqz v3, :cond_2b

    .line 657
    .line 658
    sget-boolean v3, LV90;->w0:Z

    .line 659
    .line 660
    if-nez v3, :cond_2a

    .line 661
    .line 662
    sget-boolean v3, LV90;->v0:Z

    .line 663
    .line 664
    if-nez v3, :cond_2b

    .line 665
    .line 666
    :cond_2a
    iput-boolean v5, v1, Ly90;->g:Z

    .line 667
    .line 668
    goto :goto_11

    .line 669
    :cond_2b
    if-eqz v2, :cond_2c

    .line 670
    .line 671
    sget-boolean v2, LV90;->w0:Z

    .line 672
    .line 673
    if-eqz v2, :cond_2c

    .line 674
    .line 675
    iput-boolean v5, v1, Ly90;->g:Z

    .line 676
    .line 677
    goto :goto_11

    .line 678
    :cond_2c
    iget-boolean v2, v1, Ly90;->f:Z

    .line 679
    .line 680
    if-eqz v2, :cond_2d

    .line 681
    .line 682
    sget-boolean v2, LV90;->v0:Z

    .line 683
    .line 684
    if-nez v2, :cond_2d

    .line 685
    .line 686
    iput-boolean v5, v1, Ly90;->g:Z

    .line 687
    .line 688
    :cond_2d
    :goto_11
    iget-boolean v1, v1, Ly90;->g:Z

    .line 689
    .line 690
    if-eqz v1, :cond_2e

    .line 691
    .line 692
    const v1, 0x7f120055

    .line 693
    .line 694
    .line 695
    iget-object v2, v0, Lk90;->p:Landroid/content/Context;

    .line 696
    .line 697
    const/4 v3, 0x0

    .line 698
    invoke-static {v2, v1, v3}, Lox0;->c(Landroid/content/Context;IZ)V

    .line 699
    .line 700
    .line 701
    :cond_2e
    iget-object v1, v0, Lk90;->n:Landroidx/appcompat/app/d;

    .line 702
    .line 703
    if-eqz v1, :cond_2f

    .line 704
    .line 705
    invoke-virtual {v1}, LK5;->dismiss()V

    .line 706
    .line 707
    .line 708
    :cond_2f
    iget-object v1, v0, Lk90;->n:Landroidx/appcompat/app/d;

    .line 709
    .line 710
    if-eqz v1, :cond_31

    .line 711
    .line 712
    invoke-virtual {v1}, LK5;->dismiss()V

    .line 713
    .line 714
    .line 715
    goto :goto_12

    .line 716
    :cond_30
    const v2, 0x7f0a08c3

    .line 717
    .line 718
    .line 719
    if-ne v1, v2, :cond_31

    .line 720
    .line 721
    iget-object v1, v0, Lk90;->n:Landroidx/appcompat/app/d;

    .line 722
    .line 723
    if-eqz v1, :cond_31

    .line 724
    .line 725
    invoke-virtual {v1}, LK5;->dismiss()V

    .line 726
    .line 727
    .line 728
    :cond_31
    :goto_12
    return-void

    .line 729
    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .line 1
    const/4 p1, 0x0

    .line 2
    iput-object p1, p0, Lk90;->n:Landroidx/appcompat/app/d;

    .line 3
    .line 4
    iget-object p1, p0, Lp90;->C:Lp90$c;

    .line 5
    .line 6
    const/4 v0, 0x0

    .line 7
    iput-boolean v0, p1, Lp90$c;->a:Z

    .line 8
    .line 9
    iput-boolean v0, p1, Lp90$c;->b:Z

    .line 10
    .line 11
    return-void
.end method
