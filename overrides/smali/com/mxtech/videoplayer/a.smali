.class public Lcom/mxtech/videoplayer/a;
.super Lcom/mxtech/videoplayer/ActivityList;
.source "ActivityMediaList.java"

# interfaces
.implements LyD;
.implements LFX$b;
.implements Landroid/os/Handler$Callback;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;
.implements LSJ;
.implements Lcom/mxtech/videoplayer/k$c;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mxtech/videoplayer/a$f;,
        Lcom/mxtech/videoplayer/a$d;,
        Lcom/mxtech/videoplayer/a$e;
    }
.end annotation


# static fields
.field public static final synthetic J0:I


# instance fields
.field public A0:Landroidx/drawerlayout/widget/DrawerLayout;

.field public B0:Lcom/google/android/material/navigation/NavigationView;

.field public C0:Landroid/graphics/drawable/Drawable;

.field public D0:Lw7;

.field public E0:Lcom/mxtech/videoplayer/usb/a;

.field public F0:[LLw;

.field public G0:Lcom/mxtech/videoplayer/a$f;

.field public final H0:Lxn0;

.field public final I0:LGX;

.field public q0:Lcom/m/x/player/pandora/common/fromstack/FromStack;

.field public final r0:Landroid/os/Handler;

.field public s0:LPR;

.field public t0:Landroid/widget/TextView;

.field public u0:Landroid/widget/RelativeLayout;

.field public v0:Landroid/view/MenuItem;

.field public w0:Ljava/lang/String;

.field public x0:Z

.field public y0:LYx0;

.field public z0:Lcom/mxtech/videoplayer/drawerlayout/NavigationDrawerContentBase;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lcom/mxtech/videoplayer/ActivityList;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/os/Handler;

    .line 5
    .line 6
    new-instance v1, Lcom/mxtech/videoplayer/a$d;

    .line 7
    .line 8
    invoke-direct {v1, p0}, Lcom/mxtech/videoplayer/a$d;-><init>(Lcom/mxtech/videoplayer/a;)V

    .line 9
    .line 10
    .line 11
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lcom/mxtech/videoplayer/a;->r0:Landroid/os/Handler;

    .line 15
    .line 16
    new-instance v0, Lxn0;

    .line 17
    .line 18
    invoke-static {}, LqV;->c()Ljava/util/concurrent/ExecutorService;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    invoke-direct {v0, v1}, Lxn0;-><init>(Ljava/util/concurrent/ExecutorService;)V

    .line 23
    .line 24
    .line 25
    iput-object v0, p0, Lcom/mxtech/videoplayer/a;->H0:Lxn0;

    .line 26
    .line 27
    new-instance v0, LGX;

    .line 28
    .line 29
    invoke-direct {v0, p0}, LGX;-><init>(Landroid/content/Context;)V

    .line 30
    .line 31
    .line 32
    iput-object v0, p0, Lcom/mxtech/videoplayer/a;->I0:LGX;

    .line 33
    .line 34
    return-void
.end method

.method public static Q2()V
    .locals 2

    .line 1
    const-class v0, Lcom/mxtech/videoplayer/a;

    .line 2
    .line 3
    invoke-static {v0}, Le2;->c(Ljava/lang/Class;)Ljava/util/ArrayList;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-eqz v1, :cond_0

    .line 16
    .line 17
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    check-cast v1, Lcom/mxtech/videoplayer/a;

    .line 22
    .line 23
    invoke-virtual {v1}, Lcom/mxtech/videoplayer/a;->R2()V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    return-void
.end method


# virtual methods
.method public final E2(I)Z
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->G0:Lcom/mxtech/videoplayer/a$f;

    .line 2
    .line 3
    if-nez v0, :cond_6

    .line 4
    .line 5
    iget-object v0, p0, Lcom/mxtech/videoplayer/ActivityList;->h0:Lcom/mxtech/videoplayer/ActivityList$b;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    iget-boolean v0, v0, Lcom/mxtech/videoplayer/ActivityList$b;->k:Z

    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    goto/16 :goto_2

    .line 14
    .line 15
    :cond_0
    iget-object v0, p0, Lcom/mxtech/videoplayer/ActivityList;->k0:Lcom/mxtech/videoplayer/ActivityList$SwipeRefresher;

    .line 16
    .line 17
    if-eqz v0, :cond_1

    .line 18
    .line 19
    iget-boolean v0, v0, Lcom/mxtech/videoplayer/ActivityList$SwipeRefresher;->n0:Z

    .line 20
    .line 21
    if-nez v0, :cond_6

    .line 22
    .line 23
    :cond_1
    invoke-static {}, LV90;->z()Ljava/util/TreeMap;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    new-instance v1, Ljava/util/ArrayList;

    .line 28
    .line 29
    invoke-interface {v0}, Ljava/util/Map;->size()I

    .line 30
    .line 31
    .line 32
    move-result v2

    .line 33
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 34
    .line 35
    .line 36
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 45
    .line 46
    .line 47
    move-result v2

    .line 48
    const/4 v3, 0x1

    .line 49
    if-eqz v2, :cond_3

    .line 50
    .line 51
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v2

    .line 55
    check-cast v2, Ljava/util/Map$Entry;

    .line 56
    .line 57
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v4

    .line 61
    check-cast v4, Ljava/lang/Integer;

    .line 62
    .line 63
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 64
    .line 65
    .line 66
    move-result v4

    .line 67
    and-int/2addr v3, v4

    .line 68
    if-eqz v3, :cond_2

    .line 69
    .line 70
    new-instance v3, Lcom/mxtech/videoplayer/a$e;

    .line 71
    .line 72
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object v4

    .line 76
    check-cast v4, Ljava/lang/String;

    .line 77
    .line 78
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v2

    .line 82
    check-cast v2, Ljava/lang/Integer;

    .line 83
    .line 84
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 85
    .line 86
    .line 87
    move-result v2

    .line 88
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 89
    .line 90
    .line 91
    iput-object v4, v3, Lcom/mxtech/videoplayer/a$e;->a:Ljava/lang/String;

    .line 92
    .line 93
    iput v2, v3, Lcom/mxtech/videoplayer/a$e;->b:I

    .line 94
    .line 95
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 96
    .line 97
    .line 98
    goto :goto_0

    .line 99
    :cond_3
    new-instance v0, Lcom/mxtech/videoplayer/a$f;

    .line 100
    .line 101
    invoke-direct {v0, p0}, Lcom/mxtech/videoplayer/a$f;-><init>(Lcom/mxtech/videoplayer/a;)V

    .line 102
    .line 103
    .line 104
    iput-object v0, p0, Lcom/mxtech/videoplayer/a;->G0:Lcom/mxtech/videoplayer/a$f;

    .line 105
    .line 106
    invoke-static {}, LqV;->c()Ljava/util/concurrent/ExecutorService;

    .line 107
    .line 108
    .line 109
    move-result-object v2

    .line 110
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 111
    .line 112
    .line 113
    move-result v4

    .line 114
    new-array v4, v4, [Lcom/mxtech/videoplayer/a$e;

    .line 115
    .line 116
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 117
    .line 118
    .line 119
    move-result-object v1

    .line 120
    check-cast v1, [Lcom/mxtech/videoplayer/a$e;

    .line 121
    .line 122
    invoke-virtual {v0, v2, v1}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 123
    .line 124
    .line 125
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/ActivityList;->B2()Landroidx/fragment/app/Fragment;

    .line 126
    .line 127
    .line 128
    move-result-object v0

    .line 129
    instance-of v1, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 130
    .line 131
    if-eqz v1, :cond_5

    .line 132
    .line 133
    check-cast v0, Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 134
    .line 135
    iget-object v0, v0, Lin;->d:Ljava/util/HashSet;

    .line 136
    .line 137
    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 138
    .line 139
    .line 140
    move-result-object v1

    .line 141
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 142
    .line 143
    .line 144
    move-result v2

    .line 145
    if-eqz v2, :cond_4

    .line 146
    .line 147
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 148
    .line 149
    .line 150
    move-result-object v2

    .line 151
    check-cast v2, Landroid/os/AsyncTask;

    .line 152
    .line 153
    invoke-virtual {v2, v3}, Landroid/os/AsyncTask;->cancel(Z)Z

    .line 154
    .line 155
    .line 156
    goto :goto_1

    .line 157
    :cond_4
    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 158
    .line 159
    .line 160
    :cond_5
    invoke-virtual {p0, p1}, Lcom/mxtech/videoplayer/ActivityList;->F2(I)V

    .line 161
    .line 162
    .line 163
    return v3

    .line 164
    :cond_6
    :goto_2
    const/4 p1, 0x0

    .line 165
    return p1
.end method

.method public final H2()V
    .locals 0

    .line 1
    invoke-super {p0}, Lcom/mxtech/videoplayer/ActivityList;->H2()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/a;->Z2()V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public J2()Lcom/mxtech/videoplayer/drawerlayout/NavigationDrawerContentBase;
    .locals 1

    .line 1
    new-instance v0, Lcom/mxtech/videoplayer/drawerlayout/view/NavigationDrawerContentLocal;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lcom/mxtech/videoplayer/drawerlayout/view/NavigationDrawerContentLocal;-><init>(Lcom/mxtech/videoplayer/a;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method

.method public final K2()Landroid/view/View;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/ActivityList;->B2()Landroidx/fragment/app/Fragment;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    instance-of v0, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/ActivityList;->B2()Landroidx/fragment/app/Fragment;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    check-cast v0, Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 14
    .line 15
    iget-object v0, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;->x:Landroid/view/View;

    .line 16
    .line 17
    return-object v0

    .line 18
    :cond_0
    const/4 v0, 0x0

    .line 19
    return-object v0
.end method

.method public L2()V
    .locals 4

    .line 1
    const v0, 0x7f0a0277

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/e;->findViewById(I)Landroid/view/View;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    check-cast v0, Landroidx/drawerlayout/widget/DrawerLayout;

    .line 9
    .line 10
    iput-object v0, p0, Lcom/mxtech/videoplayer/a;->A0:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 11
    .line 12
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/a;->U2()Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    const/4 v1, 0x0

    .line 17
    if-nez v0, :cond_0

    .line 18
    .line 19
    invoke-virtual {p0, v1}, Lcom/mxtech/videoplayer/a;->S2(Z)V

    .line 20
    .line 21
    .line 22
    return-void

    .line 23
    :cond_0
    const v0, 0x7f0a0583

    .line 24
    .line 25
    .line 26
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/e;->findViewById(I)Landroid/view/View;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    check-cast v0, Lcom/google/android/material/navigation/NavigationView;

    .line 31
    .line 32
    iput-object v0, p0, Lcom/mxtech/videoplayer/a;->B0:Lcom/google/android/material/navigation/NavigationView;

    .line 33
    .line 34
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/a;->J2()Lcom/mxtech/videoplayer/drawerlayout/NavigationDrawerContentBase;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    iput-object v0, p0, Lcom/mxtech/videoplayer/a;->z0:Lcom/mxtech/videoplayer/drawerlayout/NavigationDrawerContentBase;

    .line 39
    .line 40
    invoke-virtual {v0, p0}, Lcom/mxtech/videoplayer/drawerlayout/NavigationDrawerContentBase;->setDrawerListener(LSJ;)V

    .line 41
    .line 42
    .line 43
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->z0:Lcom/mxtech/videoplayer/drawerlayout/NavigationDrawerContentBase;

    .line 44
    .line 45
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/a;->j()Lcom/m/x/player/pandora/common/fromstack/FromStack;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    invoke-virtual {v0, v2}, Lcom/mxtech/videoplayer/drawerlayout/NavigationDrawerContentBase;->setFromStack(Lcom/m/x/player/pandora/common/fromstack/FromStack;)V

    .line 50
    .line 51
    .line 52
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 53
    .line 54
    const/4 v2, -0x1

    .line 55
    invoke-direct {v0, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 56
    .line 57
    .line 58
    iget-object v2, p0, Lcom/mxtech/videoplayer/a;->B0:Lcom/google/android/material/navigation/NavigationView;

    .line 59
    .line 60
    iget-object v3, p0, Lcom/mxtech/videoplayer/a;->z0:Lcom/mxtech/videoplayer/drawerlayout/NavigationDrawerContentBase;

    .line 61
    .line 62
    invoke-virtual {v2, v3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 63
    .line 64
    .line 65
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->A0:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 66
    .line 67
    new-instance v2, Lcom/mxtech/videoplayer/a$b;

    .line 68
    .line 69
    invoke-direct {v2, p0}, Lcom/mxtech/videoplayer/a$b;-><init>(Lcom/mxtech/videoplayer/a;)V

    .line 70
    .line 71
    .line 72
    invoke-virtual {v0, v2}, Landroidx/drawerlayout/widget/DrawerLayout;->a(Landroidx/drawerlayout/widget/DrawerLayout$d;)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/a;->Z2()V

    .line 76
    .line 77
    .line 78
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->z0:Lcom/mxtech/videoplayer/drawerlayout/NavigationDrawerContentBase;

    .line 79
    .line 80
    if-eqz v0, :cond_3

    .line 81
    .line 82
    sget-boolean v2, Lcom/mxtech/videoplayer/usb/a;->b:Z

    .line 83
    .line 84
    iget-object v0, v0, Lcom/mxtech/videoplayer/drawerlayout/NavigationDrawerContentBase;->q:Landroid/view/View;

    .line 85
    .line 86
    if-nez v0, :cond_1

    .line 87
    .line 88
    goto :goto_1

    .line 89
    :cond_1
    if-eqz v2, :cond_2

    .line 90
    .line 91
    goto :goto_0

    .line 92
    :cond_2
    const/16 v1, 0x8

    .line 93
    .line 94
    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 95
    .line 96
    .line 97
    :cond_3
    :goto_1
    return-void
.end method

.method public M2()V
    .locals 2

    .line 1
    invoke-static {}, LV90;->M()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "black_"

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-nez v1, :cond_1

    .line 12
    .line 13
    const-string v1, "white"

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    if-nez v1, :cond_1

    .line 20
    .line 21
    const-string v1, "white2"

    .line 22
    .line 23
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-eqz v0, :cond_0

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_0
    iget-object v0, p0, Lzx0;->H:Landroidx/appcompat/widget/Toolbar;

    .line 31
    .line 32
    const v1, 0x7f0801df

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/Toolbar;->setNavigationIcon(I)V

    .line 36
    .line 37
    .line 38
    goto :goto_1

    .line 39
    :cond_1
    :goto_0
    iget-object v0, p0, Lzx0;->H:Landroidx/appcompat/widget/Toolbar;

    .line 40
    .line 41
    const v1, 0x7f0805f2

    .line 42
    .line 43
    .line 44
    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/Toolbar;->setNavigationIcon(I)V

    .line 45
    .line 46
    .line 47
    :goto_1
    return-void
.end method

.method public N2()V
    .locals 0

    .line 1
    return-void
.end method

.method public final O2()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/a;->W2()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public final P2(Landroid/content/Intent;Z)V
    .locals 7

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    new-instance v1, Landroid/os/Bundle;

    .line 13
    .line 14
    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 15
    .line 16
    .line 17
    const-string v2, "android.intent.action.SEARCH"

    .line 18
    .line 19
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    const-string v2, "media_list:target"

    .line 24
    .line 25
    const-string v3, "media_list:type"

    .line 26
    .line 27
    if-eqz v0, :cond_7

    .line 28
    .line 29
    const-string v0, "query"

    .line 30
    .line 31
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    const-string v4, ""

    .line 36
    .line 37
    if-nez v0, :cond_1

    .line 38
    .line 39
    move-object v0, v4

    .line 40
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 41
    .line 42
    .line 43
    move-result v5

    .line 44
    if-lez v5, :cond_2

    .line 45
    .line 46
    :try_start_0
    invoke-static {}, LSW;->p()LSW;

    .line 47
    .line 48
    .line 49
    move-result-object v5
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 50
    const/4 v6, 0x0

    .line 51
    :try_start_1
    invoke-virtual {v5, v0, v6}, LSW;->F(Ljava/lang/String;Ljava/sql/Timestamp;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 52
    .line 53
    .line 54
    goto :goto_0

    .line 55
    :catchall_0
    move-exception v6

    .line 56
    :try_start_2
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 57
    .line 58
    .line 59
    throw v6
    :try_end_2
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_2 .. :try_end_2} :catch_0

    .line 60
    :catch_0
    move-exception v5

    .line 61
    const-string v6, "MX.List.Media"

    .line 62
    .line 63
    invoke-static {v6, v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 64
    .line 65
    .line 66
    :cond_2
    :goto_0
    const-string v4, "android.speech.extra.RESULTS"

    .line 67
    .line 68
    invoke-virtual {p1, v4}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    .line 69
    .line 70
    .line 71
    move-result-object p1

    .line 72
    if-nez p1, :cond_3

    .line 73
    .line 74
    const-string p1, "search"

    .line 75
    .line 76
    invoke-virtual {v1, v3, p1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    invoke-virtual {v1, v2, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    goto :goto_1

    .line 83
    :cond_3
    const-string v0, "search_multi"

    .line 84
    .line 85
    invoke-virtual {v1, v3, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 89
    .line 90
    .line 91
    :goto_1
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/ActivityList;->B2()Landroidx/fragment/app/Fragment;

    .line 92
    .line 93
    .line 94
    move-result-object p1

    .line 95
    check-cast p1, Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 96
    .line 97
    if-eqz p1, :cond_9

    .line 98
    .line 99
    iget-object v0, p1, Lcom/mxtech/videoplayer/list/MediaListFragment;->r:LUd;

    .line 100
    .line 101
    iget v0, v0, LUd;->d:I

    .line 102
    .line 103
    and-int/lit8 v0, v0, 0x1

    .line 104
    .line 105
    if-eqz v0, :cond_9

    .line 106
    .line 107
    iput-object v1, p1, Lcom/mxtech/videoplayer/list/MediaListFragment;->K:Landroid/os/Bundle;

    .line 108
    .line 109
    iget-boolean p2, p1, Lcom/mxtech/videoplayer/list/MediaListFragment;->p:Z

    .line 110
    .line 111
    if-eqz p2, :cond_4

    .line 112
    .line 113
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->isResumed()Z

    .line 114
    .line 115
    .line 116
    invoke-virtual {p1}, Lcom/mxtech/videoplayer/list/MediaListFragment;->U1()V

    .line 117
    .line 118
    .line 119
    :cond_4
    invoke-virtual {p1}, Lcom/mxtech/videoplayer/list/MediaListFragment;->S1()V

    .line 120
    .line 121
    .line 122
    invoke-virtual {p1, v1}, Lcom/mxtech/videoplayer/list/MediaListFragment;->R1(Landroid/os/Bundle;)V

    .line 123
    .line 124
    .line 125
    iget-boolean p2, p1, Lcom/mxtech/videoplayer/list/MediaListFragment;->p:Z

    .line 126
    .line 127
    if-eqz p2, :cond_5

    .line 128
    .line 129
    iget-object p2, p1, Lcom/mxtech/videoplayer/list/MediaListFragment;->r:LUd;

    .line 130
    .line 131
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 132
    .line 133
    .line 134
    invoke-virtual {p1}, Lcom/mxtech/videoplayer/list/MediaListFragment;->K1()V

    .line 135
    .line 136
    .line 137
    sget-object p2, Lcom/mxtech/videoplayer/L;->s:LUW;

    .line 138
    .line 139
    invoke-virtual {p2, p1}, LUW;->b(LUW$d;)V

    .line 140
    .line 141
    .line 142
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->isResumed()Z

    .line 143
    .line 144
    .line 145
    move-result p2

    .line 146
    if-eqz p2, :cond_5

    .line 147
    .line 148
    invoke-virtual {p1}, Lcom/mxtech/videoplayer/list/MediaListFragment;->T1()V

    .line 149
    .line 150
    .line 151
    :cond_5
    iget-object p2, p1, Lcom/mxtech/videoplayer/list/MediaListFragment;->n:Lcom/mxtech/videoplayer/a;

    .line 152
    .line 153
    iget-object p2, p2, Lcom/mxtech/videoplayer/ActivityList;->e0:Landroid/view/Menu;

    .line 154
    .line 155
    if-eqz p2, :cond_6

    .line 156
    .line 157
    invoke-virtual {p1}, Lcom/mxtech/videoplayer/list/MediaListFragment;->x2()V

    .line 158
    .line 159
    .line 160
    invoke-virtual {p1, p2}, Lcom/mxtech/videoplayer/list/MediaListFragment;->onPrepareOptionsMenu(Landroid/view/Menu;)V

    .line 161
    .line 162
    .line 163
    :cond_6
    return-void

    .line 164
    :cond_7
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 165
    .line 166
    .line 167
    move-result-object p1

    .line 168
    if-eqz p1, :cond_8

    .line 169
    .line 170
    const-string v0, "uri"

    .line 171
    .line 172
    invoke-virtual {v1, v3, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    .line 174
    .line 175
    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 176
    .line 177
    .line 178
    goto :goto_2

    .line 179
    :cond_8
    const-string p1, "root"

    .line 180
    .line 181
    invoke-virtual {v1, v3, p1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    .line 183
    .line 184
    :cond_9
    :goto_2
    invoke-virtual {p0, v1, p2}, Lcom/mxtech/videoplayer/ActivityList;->C2(Landroid/os/Bundle;Z)V

    .line 185
    .line 186
    .line 187
    return-void
.end method

.method public final synthetic Q(Ljava/lang/String;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final Q0(Lcom/mxtech/media/service/a;)Lcom/mxtech/media/service/a;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->I0:LGX;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, LGX;->Q0(Lcom/mxtech/media/service/a;)Lcom/mxtech/media/service/a;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    return-object p1
.end method

.method public final R2()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->r0:Landroid/os/Handler;

    .line 2
    .line 3
    const/16 v1, 0x64

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 6
    .line 7
    .line 8
    const/4 v2, 0x0

    .line 9
    int-to-long v2, v2

    .line 10
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public S2(Z)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->A0:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 2
    .line 3
    if-eqz v0, :cond_2

    .line 4
    .line 5
    if-eqz p1, :cond_1

    .line 6
    .line 7
    invoke-static {}, Lp3;->b()Z

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    if-nez p1, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const/4 p1, 0x0

    .line 15
    goto :goto_1

    .line 16
    :cond_1
    :goto_0
    const/4 p1, 0x1

    .line 17
    :goto_1
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->A0:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 18
    .line 19
    new-instance v1, LT1;

    .line 20
    .line 21
    invoke-direct {v1, p0, p1}, LT1;-><init>(Lcom/mxtech/videoplayer/a;I)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 25
    .line 26
    .line 27
    :cond_2
    return-void
.end method

.method public final T2(Ljava/lang/CharSequence;)V
    .locals 1

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-lez v0, :cond_0

    .line 8
    .line 9
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->t0:Landroid/widget/TextView;

    .line 10
    .line 11
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 12
    .line 13
    .line 14
    iget-object p1, p0, Lcom/mxtech/videoplayer/a;->u0:Landroid/widget/RelativeLayout;

    .line 15
    .line 16
    const/4 v0, 0x0

    .line 17
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0, v0}, Lzx0;->j2(Z)V

    .line 21
    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    iget-object p1, p0, Lcom/mxtech/videoplayer/a;->u0:Landroid/widget/RelativeLayout;

    .line 25
    .line 26
    const/16 v0, 0x8

    .line 27
    .line 28
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 29
    .line 30
    .line 31
    const/4 p1, 0x1

    .line 32
    invoke-virtual {p0, p1}, Lzx0;->j2(Z)V

    .line 33
    .line 34
    .line 35
    :goto_0
    return-void
.end method

.method public U2()Z
    .locals 1

    .line 1
    sget-object v0, LlV;->y:LlV;

    .line 2
    .line 3
    invoke-virtual {v0}, LlV;->j()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->A0:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    const/4 v0, 0x1

    .line 14
    goto :goto_0

    .line 15
    :cond_0
    const/4 v0, 0x0

    .line 16
    :goto_0
    return v0
.end method

.method public final V2(ILcom/mxtech/videoplayer/a;Lcom/mxtech/videoplayer/a;)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/ActivityList;->B2()Landroidx/fragment/app/Fragment;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    instance-of v0, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 6
    .line 7
    if-eqz v0, :cond_3

    .line 8
    .line 9
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/ActivityList;->B2()Landroidx/fragment/app/Fragment;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    check-cast v0, Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 14
    .line 15
    iget-object v1, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;->x:Landroid/view/View;

    .line 16
    .line 17
    if-eqz v1, :cond_3

    .line 18
    .line 19
    iget-object v1, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;->t:Lcom/mxtech/videoplayer/widget/RecyclerViewEmptySupport;

    .line 20
    .line 21
    if-nez v1, :cond_0

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    const/4 v2, 0x0

    .line 25
    iput v2, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;->O:I

    .line 26
    .line 27
    iget-object v1, v1, Landroidx/recyclerview/widget/RecyclerView;->w0:Ljava/util/ArrayList;

    .line 28
    .line 29
    iget-object v2, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;->h0:Lcom/mxtech/videoplayer/list/MediaListFragment$c;

    .line 30
    .line 31
    if-eqz v1, :cond_1

    .line 32
    .line 33
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    :cond_1
    if-nez p1, :cond_2

    .line 37
    .line 38
    iget-object v1, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;->t:Lcom/mxtech/videoplayer/widget/RecyclerViewEmptySupport;

    .line 39
    .line 40
    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->h(Landroidx/recyclerview/widget/RecyclerView$q;)V

    .line 41
    .line 42
    .line 43
    iget-object v1, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;->x:Landroid/view/View;

    .line 44
    .line 45
    const/high16 v2, 0x3f800000    # 1.0f

    .line 46
    .line 47
    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    .line 48
    .line 49
    .line 50
    iget-object v1, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;->x:Landroid/view/View;

    .line 51
    .line 52
    invoke-virtual {v1, v2}, Landroid/view/View;->setScaleY(F)V

    .line 53
    .line 54
    .line 55
    iget-object v1, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;->x:Landroid/view/View;

    .line 56
    .line 57
    invoke-virtual {v1, v2}, Landroid/view/View;->setScaleX(F)V

    .line 58
    .line 59
    .line 60
    :cond_2
    iget-object v1, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;->x:Landroid/view/View;

    .line 61
    .line 62
    invoke-virtual {v1, p1}, Landroid/view/View;->setVisibility(I)V

    .line 63
    .line 64
    .line 65
    iget-object p1, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;->x:Landroid/view/View;

    .line 66
    .line 67
    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 68
    .line 69
    .line 70
    iget-object p1, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;->x:Landroid/view/View;

    .line 71
    .line 72
    invoke-virtual {p1, p3}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 73
    .line 74
    .line 75
    :cond_3
    :goto_0
    return-void
.end method

.method public final synthetic W()V
    .locals 0

    .line 1
    return-void
.end method

.method public W0()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    new-instance v0, Landroid/content/Intent;

    .line 9
    .line 10
    const-class v1, Lcom/mxtech/videoplayer/list/UsbActivityMediaList;

    .line 11
    .line 12
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, v0}, LiV;->startActivity(Landroid/content/Intent;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public final W2()V
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/a;->K2()Landroid/view/View;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->w0:Ljava/lang/String;

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    if-eqz v0, :cond_2

    .line 12
    .line 13
    iget-object v0, p0, Lzx0;->I:Landroidx/appcompat/widget/Toolbar;

    .line 14
    .line 15
    if-nez v0, :cond_2

    .line 16
    .line 17
    iget-boolean v0, p0, Lcom/mxtech/videoplayer/a;->x0:Z

    .line 18
    .line 19
    if-eqz v0, :cond_1

    .line 20
    .line 21
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/a;->K2()Landroid/view/View;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    if-eqz v0, :cond_1

    .line 30
    .line 31
    invoke-virtual {p0, v1, p0, p0}, Lcom/mxtech/videoplayer/a;->V2(ILcom/mxtech/videoplayer/a;Lcom/mxtech/videoplayer/a;)V

    .line 32
    .line 33
    .line 34
    :cond_1
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->v0:Landroid/view/MenuItem;

    .line 35
    .line 36
    if-eqz v0, :cond_4

    .line 37
    .line 38
    const/4 v1, 0x1

    .line 39
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 40
    .line 41
    .line 42
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->v0:Landroid/view/MenuItem;

    .line 43
    .line 44
    iget-boolean v2, p0, Lcom/mxtech/videoplayer/a;->x0:Z

    .line 45
    .line 46
    xor-int/2addr v1, v2

    .line 47
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 48
    .line 49
    .line 50
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->v0:Landroid/view/MenuItem;

    .line 51
    .line 52
    iget-object v1, p0, Lcom/mxtech/videoplayer/a;->w0:Ljava/lang/String;

    .line 53
    .line 54
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setTitle(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 55
    .line 56
    .line 57
    goto :goto_0

    .line 58
    :cond_2
    iget-boolean v0, p0, Lcom/mxtech/videoplayer/a;->x0:Z

    .line 59
    .line 60
    if-eqz v0, :cond_3

    .line 61
    .line 62
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/a;->K2()Landroid/view/View;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    .line 67
    .line 68
    .line 69
    move-result v0

    .line 70
    const/16 v2, 0x8

    .line 71
    .line 72
    if-eq v0, v2, :cond_3

    .line 73
    .line 74
    const/4 v0, 0x0

    .line 75
    invoke-virtual {p0, v2, v0, v0}, Lcom/mxtech/videoplayer/a;->V2(ILcom/mxtech/videoplayer/a;Lcom/mxtech/videoplayer/a;)V

    .line 76
    .line 77
    .line 78
    :cond_3
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->v0:Landroid/view/MenuItem;

    .line 79
    .line 80
    if-eqz v0, :cond_4

    .line 81
    .line 82
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 83
    .line 84
    .line 85
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->v0:Landroid/view/MenuItem;

    .line 86
    .line 87
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 88
    .line 89
    .line 90
    :cond_4
    :goto_0
    return-void
.end method

.method public final X0(LM90;Ljava/lang/String;)V
    .locals 5

    .line 1
    const-string v0, "list.floating_action_button"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    if-nez p2, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    const/4 v3, -0x1

    .line 9
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    .line 10
    .line 11
    .line 12
    move-result v4

    .line 13
    sparse-switch v4, :sswitch_data_0

    .line 14
    .line 15
    .line 16
    goto/16 :goto_0

    .line 17
    .line 18
    :sswitch_0
    const-string v4, "list.draw_playtime_over_thumbnail"

    .line 19
    .line 20
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    move-result v4

    .line 24
    if-nez v4, :cond_1

    .line 25
    .line 26
    goto/16 :goto_0

    .line 27
    .line 28
    :cond_1
    const/16 v3, 0x14

    .line 29
    .line 30
    goto/16 :goto_0

    .line 31
    .line 32
    :sswitch_1
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result v4

    .line 36
    if-nez v4, :cond_2

    .line 37
    .line 38
    goto/16 :goto_0

    .line 39
    .line 40
    :cond_2
    const/16 v3, 0x13

    .line 41
    .line 42
    goto/16 :goto_0

    .line 43
    .line 44
    :sswitch_2
    const-string v4, "local_sorts_rule_played_time"

    .line 45
    .line 46
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    move-result v4

    .line 50
    if-nez v4, :cond_3

    .line 51
    .line 52
    goto/16 :goto_0

    .line 53
    .line 54
    :cond_3
    const/16 v3, 0x12

    .line 55
    .line 56
    goto/16 :goto_0

    .line 57
    .line 58
    :sswitch_3
    const-string v4, "list.last_media_typeface"

    .line 59
    .line 60
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    move-result v4

    .line 64
    if-nez v4, :cond_4

    .line 65
    .line 66
    goto/16 :goto_0

    .line 67
    .line 68
    :cond_4
    const/16 v3, 0x11

    .line 69
    .line 70
    goto/16 :goto_0

    .line 71
    .line 72
    :sswitch_4
    const-string v4, "local_sorts_rule_status"

    .line 73
    .line 74
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 75
    .line 76
    .line 77
    move-result v4

    .line 78
    if-nez v4, :cond_5

    .line 79
    .line 80
    goto/16 :goto_0

    .line 81
    .line 82
    :cond_5
    const/16 v3, 0x10

    .line 83
    .line 84
    goto/16 :goto_0

    .line 85
    .line 86
    :sswitch_5
    const-string v4, "local_sorts_rule_resolution"

    .line 87
    .line 88
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 89
    .line 90
    .line 91
    move-result v4

    .line 92
    if-nez v4, :cond_6

    .line 93
    .line 94
    goto/16 :goto_0

    .line 95
    .line 96
    :cond_6
    const/16 v3, 0xf

    .line 97
    .line 98
    goto/16 :goto_0

    .line 99
    .line 100
    :sswitch_6
    const-string v4, "local_sorts_rule_length"

    .line 101
    .line 102
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 103
    .line 104
    .line 105
    move-result v4

    .line 106
    if-nez v4, :cond_7

    .line 107
    .line 108
    goto/16 :goto_0

    .line 109
    .line 110
    :cond_7
    const/16 v3, 0xe

    .line 111
    .line 112
    goto/16 :goto_0

    .line 113
    .line 114
    :sswitch_7
    const-string v4, "local_sorts_rule_title"

    .line 115
    .line 116
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 117
    .line 118
    .line 119
    move-result v4

    .line 120
    if-nez v4, :cond_8

    .line 121
    .line 122
    goto/16 :goto_0

    .line 123
    .line 124
    :cond_8
    const/16 v3, 0xd

    .line 125
    .line 126
    goto/16 :goto_0

    .line 127
    .line 128
    :sswitch_8
    const-string v4, "subtitle_folder"

    .line 129
    .line 130
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 131
    .line 132
    .line 133
    move-result v4

    .line 134
    if-nez v4, :cond_9

    .line 135
    .line 136
    goto/16 :goto_0

    .line 137
    .line 138
    :cond_9
    const/16 v3, 0xc

    .line 139
    .line 140
    goto/16 :goto_0

    .line 141
    .line 142
    :sswitch_9
    const-string v4, "new_tagged_period"

    .line 143
    .line 144
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 145
    .line 146
    .line 147
    move-result v4

    .line 148
    if-nez v4, :cond_a

    .line 149
    .line 150
    goto/16 :goto_0

    .line 151
    .line 152
    :cond_a
    const/16 v3, 0xb

    .line 153
    .line 154
    goto/16 :goto_0

    .line 155
    .line 156
    :sswitch_a
    const-string v4, "list.sorts"

    .line 157
    .line 158
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 159
    .line 160
    .line 161
    move-result v4

    .line 162
    if-nez v4, :cond_b

    .line 163
    .line 164
    goto/16 :goto_0

    .line 165
    .line 166
    :cond_b
    const/16 v3, 0xa

    .line 167
    .line 168
    goto/16 :goto_0

    .line 169
    .line 170
    :sswitch_b
    const-string v4, "list.fields.2"

    .line 171
    .line 172
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 173
    .line 174
    .line 175
    move-result v4

    .line 176
    if-nez v4, :cond_c

    .line 177
    .line 178
    goto/16 :goto_0

    .line 179
    .line 180
    :cond_c
    const/16 v3, 0x9

    .line 181
    .line 182
    goto/16 :goto_0

    .line 183
    .line 184
    :sswitch_c
    const-string v4, "media_buttons"

    .line 185
    .line 186
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 187
    .line 188
    .line 189
    move-result v4

    .line 190
    if-nez v4, :cond_d

    .line 191
    .line 192
    goto/16 :goto_0

    .line 193
    .line 194
    :cond_d
    const/16 v3, 0x8

    .line 195
    .line 196
    goto/16 :goto_0

    .line 197
    .line 198
    :sswitch_d
    const-string v4, "list.view"

    .line 199
    .line 200
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 201
    .line 202
    .line 203
    move-result v4

    .line 204
    if-nez v4, :cond_e

    .line 205
    .line 206
    goto :goto_0

    .line 207
    :cond_e
    const/4 v3, 0x7

    .line 208
    goto :goto_0

    .line 209
    :sswitch_e
    const-string v4, "mark_last_played_media_for_each_folders"

    .line 210
    .line 211
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 212
    .line 213
    .line 214
    move-result v4

    .line 215
    if-nez v4, :cond_f

    .line 216
    .line 217
    goto :goto_0

    .line 218
    :cond_f
    const/4 v3, 0x6

    .line 219
    goto :goto_0

    .line 220
    :sswitch_f
    const-string v4, "local_sorts_rule_frame_rate"

    .line 221
    .line 222
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 223
    .line 224
    .line 225
    move-result v4

    .line 226
    if-nez v4, :cond_10

    .line 227
    .line 228
    goto :goto_0

    .line 229
    :cond_10
    const/4 v3, 0x5

    .line 230
    goto :goto_0

    .line 231
    :sswitch_10
    const-string v4, "local_sorts_rule_type"

    .line 232
    .line 233
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 234
    .line 235
    .line 236
    move-result v4

    .line 237
    if-nez v4, :cond_11

    .line 238
    .line 239
    goto :goto_0

    .line 240
    :cond_11
    const/4 v3, 0x4

    .line 241
    goto :goto_0

    .line 242
    :sswitch_11
    const-string v4, "local_sorts_rule_size"

    .line 243
    .line 244
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 245
    .line 246
    .line 247
    move-result v4

    .line 248
    if-nez v4, :cond_12

    .line 249
    .line 250
    goto :goto_0

    .line 251
    :cond_12
    const/4 v3, 0x3

    .line 252
    goto :goto_0

    .line 253
    :sswitch_12
    const-string v4, "local_sorts_rule_path"

    .line 254
    .line 255
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 256
    .line 257
    .line 258
    move-result v4

    .line 259
    if-nez v4, :cond_13

    .line 260
    .line 261
    goto :goto_0

    .line 262
    :cond_13
    const/4 v3, 0x2

    .line 263
    goto :goto_0

    .line 264
    :sswitch_13
    const-string v4, "local_sorts_rule_date"

    .line 265
    .line 266
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 267
    .line 268
    .line 269
    move-result v4

    .line 270
    if-nez v4, :cond_14

    .line 271
    .line 272
    goto :goto_0

    .line 273
    :cond_14
    const/4 v3, 0x1

    .line 274
    goto :goto_0

    .line 275
    :sswitch_14
    const-string v4, "selection_mode"

    .line 276
    .line 277
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 278
    .line 279
    .line 280
    move-result v4

    .line 281
    if-nez v4, :cond_15

    .line 282
    .line 283
    goto :goto_0

    .line 284
    :cond_15
    const/4 v3, 0x0

    .line 285
    :goto_0
    packed-switch v3, :pswitch_data_0

    .line 286
    .line 287
    .line 288
    invoke-super {p0, p1, p2}, Lcom/mxtech/videoplayer/ActivityList;->X0(LM90;Ljava/lang/String;)V

    .line 289
    .line 290
    .line 291
    goto/16 :goto_3

    .line 292
    .line 293
    :pswitch_0
    sget-boolean p1, Lvs;->g:Z

    .line 294
    .line 295
    if-eqz p1, :cond_16

    .line 296
    .line 297
    iput-boolean v1, p0, Lcom/mxtech/videoplayer/a;->x0:Z

    .line 298
    .line 299
    goto :goto_1

    .line 300
    :cond_16
    sget-object p1, LlV;->A:LM90;

    .line 301
    .line 302
    sget-boolean p2, Lvs;->i:Z

    .line 303
    .line 304
    iget-object p1, p1, LM90;->d:Landroid/content/SharedPreferences;

    .line 305
    .line 306
    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 307
    .line 308
    .line 309
    move-result p1

    .line 310
    iput-boolean p1, p0, Lcom/mxtech/videoplayer/a;->x0:Z

    .line 311
    .line 312
    :goto_1
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/a;->X2()V

    .line 313
    .line 314
    .line 315
    goto/16 :goto_3

    .line 316
    .line 317
    :pswitch_1
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/ActivityList;->B2()Landroidx/fragment/app/Fragment;

    .line 318
    .line 319
    .line 320
    move-result-object p1

    .line 321
    check-cast p1, Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 322
    .line 323
    if-eqz p1, :cond_19

    .line 324
    .line 325
    invoke-virtual {p1, v2}, Lcom/mxtech/videoplayer/list/MediaListFragment;->l2(Z)V

    .line 326
    .line 327
    .line 328
    goto :goto_3

    .line 329
    :pswitch_2
    iget-boolean p1, p0, LhV;->E:Z

    .line 330
    .line 331
    if-eqz p1, :cond_17

    .line 332
    .line 333
    sget-boolean p1, LV90;->k0:Z

    .line 334
    .line 335
    if-eqz p1, :cond_17

    .line 336
    .line 337
    invoke-static {}, Lcom/mxtech/videoplayer/k;->a()Lcom/mxtech/videoplayer/k;

    .line 338
    .line 339
    .line 340
    move-result-object p1

    .line 341
    const-string p2, "MX.List.Media"

    .line 342
    .line 343
    const/16 v0, -0x64

    .line 344
    .line 345
    invoke-virtual {p1, p0, p2, v0}, Lcom/mxtech/videoplayer/k;->b(Lcom/mxtech/videoplayer/k$c;Ljava/lang/String;I)Landroid/support/v4/media/session/MediaSessionCompat;

    .line 346
    .line 347
    .line 348
    goto :goto_3

    .line 349
    :cond_17
    invoke-static {}, Lcom/mxtech/videoplayer/k;->a()Lcom/mxtech/videoplayer/k;

    .line 350
    .line 351
    .line 352
    move-result-object p1

    .line 353
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 354
    .line 355
    .line 356
    invoke-static {p0}, Lcom/mxtech/videoplayer/k;->c(Lcom/mxtech/videoplayer/k$c;)V

    .line 357
    .line 358
    .line 359
    invoke-virtual {p1}, Lcom/mxtech/videoplayer/k;->d()V

    .line 360
    .line 361
    .line 362
    goto :goto_3

    .line 363
    :pswitch_3
    iget-boolean p1, p0, Lcom/mxtech/videoplayer/ActivityList;->j0:Z

    .line 364
    .line 365
    if-nez p1, :cond_18

    .line 366
    .line 367
    :goto_2
    iget-object p1, p0, Lcom/mxtech/videoplayer/ActivityList;->f0:Landroidx/fragment/app/FragmentManager;

    .line 368
    .line 369
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->F()I

    .line 370
    .line 371
    .line 372
    move-result p1

    .line 373
    if-lez p1, :cond_18

    .line 374
    .line 375
    iget-object p1, p0, Lcom/mxtech/videoplayer/ActivityList;->f0:Landroidx/fragment/app/FragmentManager;

    .line 376
    .line 377
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->R()Z

    .line 378
    .line 379
    .line 380
    goto :goto_2

    .line 381
    :cond_18
    new-instance p1, Landroid/content/Intent;

    .line 382
    .line 383
    const-string p2, "android.intent.action.MAIN"

    .line 384
    .line 385
    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 386
    .line 387
    .line 388
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setIntent(Landroid/content/Intent;)V

    .line 389
    .line 390
    .line 391
    invoke-virtual {p0, p1, v1}, Lcom/mxtech/videoplayer/a;->P2(Landroid/content/Intent;Z)V

    .line 392
    .line 393
    .line 394
    goto :goto_3

    .line 395
    :pswitch_4
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/a;->R2()V

    .line 396
    .line 397
    .line 398
    goto :goto_3

    .line 399
    :pswitch_5
    sget-object p1, LD90;->c:LE90;

    .line 400
    .line 401
    iget-object p1, p1, LE90;->b:Ljava/lang/String;

    .line 402
    .line 403
    invoke-static {p2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    .line 404
    .line 405
    .line 406
    move-result p1

    .line 407
    if-eqz p1, :cond_19

    .line 408
    .line 409
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/ActivityList;->B2()Landroidx/fragment/app/Fragment;

    .line 410
    .line 411
    .line 412
    move-result-object p1

    .line 413
    check-cast p1, Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 414
    .line 415
    if-eqz p1, :cond_19

    .line 416
    .line 417
    invoke-virtual {p1, v2}, Lcom/mxtech/videoplayer/list/MediaListFragment;->l2(Z)V

    .line 418
    .line 419
    .line 420
    goto :goto_3

    .line 421
    :pswitch_6
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/ActivityList;->B2()Landroidx/fragment/app/Fragment;

    .line 422
    .line 423
    .line 424
    move-result-object p1

    .line 425
    check-cast p1, Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 426
    .line 427
    if-eqz p1, :cond_19

    .line 428
    .line 429
    invoke-virtual {p1, v1}, Lcom/mxtech/videoplayer/list/MediaListFragment;->l2(Z)V

    .line 430
    .line 431
    .line 432
    :cond_19
    :goto_3
    return-void

    .line 433
    :sswitch_data_0
    .sparse-switch
        -0x7ec5678a -> :sswitch_14
        -0x727faeed -> :sswitch_13
        -0x727a3a76 -> :sswitch_12
        -0x7278be9a -> :sswitch_11
        -0x72780f61 -> :sswitch_10
        -0x6846c5e9 -> :sswitch_f
        -0x4d8cce13 -> :sswitch_e
        -0x4ba78a0b -> :sswitch_d
        -0x44ca4dda -> :sswitch_c
        -0x37ec3273 -> :sswitch_b
        -0x297112bb -> :sswitch_a
        -0x19a20c6b -> :sswitch_9
        0x42c8275 -> :sswitch_8
        0x236eed93 -> :sswitch_7
        0x3c8cd70b -> :sswitch_6
        0x487b7a51 -> :sswitch_5
        0x494c6c17 -> :sswitch_4
        0x50b5f20b -> :sswitch_3
        0x5cb76fb4 -> :sswitch_2
        0x6a13bc32 -> :sswitch_1
        0x790d2894 -> :sswitch_0
    .end sparse-switch

    .line 434
    .line 435
    .line 436
    .line 437
    .line 438
    .line 439
    .line 440
    .line 441
    .line 442
    .line 443
    .line 444
    .line 445
    .line 446
    .line 447
    .line 448
    .line 449
    .line 450
    .line 451
    .line 452
    .line 453
    .line 454
    .line 455
    .line 456
    .line 457
    .line 458
    .line 459
    .line 460
    .line 461
    .line 462
    .line 463
    .line 464
    .line 465
    .line 466
    .line 467
    .line 468
    .line 469
    .line 470
    .line 471
    .line 472
    .line 473
    .line 474
    .line 475
    .line 476
    .line 477
    .line 478
    .line 479
    .line 480
    .line 481
    .line 482
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_6
        :pswitch_1
        :pswitch_4
        :pswitch_4
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_6
    .end packed-switch
.end method

.method public final X2()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/a;->K2()Landroid/view/View;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    iget-boolean v0, p0, Lcom/mxtech/videoplayer/a;->x0:Z

    .line 9
    .line 10
    if-nez v0, :cond_1

    .line 11
    .line 12
    const/16 v0, 0x8

    .line 13
    .line 14
    const/4 v1, 0x0

    .line 15
    invoke-virtual {p0, v0, v1, v1}, Lcom/mxtech/videoplayer/a;->V2(ILcom/mxtech/videoplayer/a;Lcom/mxtech/videoplayer/a;)V

    .line 16
    .line 17
    .line 18
    :cond_1
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/a;->W2()V

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public final Y1()V
    .locals 10

    .line 1
    sget-object v0, LlV;->y:LlV;

    .line 2
    .line 3
    invoke-static {v0}, Lbe0;->b(LlV;)Landroid/content/SharedPreferences;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-string v1, "lyrics_help_pic_downloaded"

    .line 8
    .line 9
    const/4 v2, -0x1

    .line 10
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    const/4 v1, 0x1

    .line 15
    const/4 v2, 0x3

    .line 16
    const/4 v3, 0x0

    .line 17
    if-ge v0, v2, :cond_0

    .line 18
    .line 19
    new-instance v2, LZU;

    .line 20
    .line 21
    add-int/2addr v0, v1

    .line 22
    invoke-direct {v2, v0}, LZU;-><init>(I)V

    .line 23
    .line 24
    .line 25
    invoke-static {}, LqV;->d()Ljava/util/concurrent/ExecutorService;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    new-array v4, v3, [Ljava/lang/Object;

    .line 30
    .line 31
    invoke-virtual {v2, v0, v4}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 32
    .line 33
    .line 34
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    const-string v2, "android.intent.action.SEARCH"

    .line 39
    .line 40
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    move-result v0

    .line 48
    if-nez v0, :cond_3

    .line 49
    .line 50
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    .line 51
    .line 52
    .line 53
    move-result v0

    .line 54
    if-nez v0, :cond_3

    .line 55
    .line 56
    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    check-cast v0, Lcom/mxtech/videoplayer/e;

    .line 61
    .line 62
    invoke-static {}, Lcom/mxtech/videoplayer/L;->l()Landroid/content/pm/PackageInfo;

    .line 63
    .line 64
    .line 65
    move-result-object v2

    .line 66
    const-string v4, "check_update"

    .line 67
    .line 68
    invoke-static {v4, v1}, Lcom/mxtech/videoplayer/f;->a(Ljava/lang/String;Z)Z

    .line 69
    .line 70
    .line 71
    move-result v1

    .line 72
    if-eqz v1, :cond_2

    .line 73
    .line 74
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 75
    .line 76
    .line 77
    move-result-object v1

    .line 78
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object v4

    .line 82
    invoke-virtual {v1, v4}, Landroid/content/pm/PackageManager;->getInstallerPackageName(Ljava/lang/String;)Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object v1

    .line 86
    if-nez v1, :cond_1

    .line 87
    .line 88
    goto :goto_0

    .line 89
    :cond_1
    sget-object v1, Lcom/mxtech/videoplayer/L;->a:Lk8;

    .line 90
    .line 91
    iget-boolean v1, v1, Lk8;->p:Z

    .line 92
    .line 93
    if-eqz v1, :cond_2

    .line 94
    .line 95
    :goto_0
    sget-object v4, Lcom/mxtech/videoplayer/L;->a:Lk8;

    .line 96
    .line 97
    new-instance v8, Lcom/mxtech/videoplayer/e$e;

    .line 98
    .line 99
    invoke-direct {v8, v0, p0}, Lcom/mxtech/videoplayer/e$e;-><init>(Lcom/mxtech/videoplayer/e;Lcom/mxtech/videoplayer/d;)V

    .line 100
    .line 101
    .line 102
    new-instance v9, LU30;

    .line 103
    .line 104
    const/4 v0, 0x1

    .line 105
    invoke-direct {v9, v0, v2}, LU30;-><init>(ILjava/lang/Object;)V

    .line 106
    .line 107
    .line 108
    const/4 v7, 0x2

    .line 109
    move-object v5, p0

    .line 110
    move-object v6, v2

    .line 111
    invoke-virtual/range {v4 .. v9}, Lk8;->b(Lcom/mxtech/videoplayer/d;Landroid/content/pm/PackageInfo;ILcom/mxtech/videoplayer/e$e;LU30;)Z

    .line 112
    .line 113
    .line 114
    move-result v0

    .line 115
    if-nez v0, :cond_3

    .line 116
    .line 117
    :cond_2
    invoke-virtual {p0}, LiV;->getResources()Landroid/content/res/Resources;

    .line 118
    .line 119
    .line 120
    move-result-object v0

    .line 121
    check-cast v0, LuV;

    .line 122
    .line 123
    iget-object v0, v0, LuV;->a:Landroid/content/res/Resources;

    .line 124
    .line 125
    const v1, 0x7f05000e

    .line 126
    .line 127
    .line 128
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    .line 129
    .line 130
    .line 131
    move-result v0

    .line 132
    if-eqz v0, :cond_3

    .line 133
    .line 134
    sget-object v0, LlV;->A:LM90;

    .line 135
    .line 136
    iget-object v0, v0, LM90;->d:Landroid/content/SharedPreferences;

    .line 137
    .line 138
    const-string v1, "noticed_version"

    .line 139
    .line 140
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 141
    .line 142
    .line 143
    move-result v0

    .line 144
    iget v1, v2, Landroid/content/pm/PackageInfo;->versionCode:I

    .line 145
    .line 146
    int-to-long v1, v1

    .line 147
    const-wide/16 v3, 0x2710

    .line 148
    .line 149
    rem-long/2addr v1, v3

    .line 150
    long-to-int v2, v1

    .line 151
    if-ge v0, v2, :cond_3

    .line 152
    .line 153
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/d;->t2()V

    .line 154
    .line 155
    .line 156
    :cond_3
    return-void
.end method

.method public final Y2()V
    .locals 3

    .line 1
    invoke-static {}, Lp3;->b()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_1

    .line 6
    .line 7
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/ActivityList;->B2()Landroidx/fragment/app/Fragment;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    check-cast v0, Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 12
    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    new-instance v1, Ljava/util/ArrayList;

    .line 16
    .line 17
    iget-object v2, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;->F:Ljava/util/List;

    .line 18
    .line 19
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 20
    .line 21
    .line 22
    iput-object v1, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;->F:Ljava/util/List;

    .line 23
    .line 24
    invoke-virtual {v0, v1}, Lcom/mxtech/videoplayer/list/MediaListFragment;->N1(Ljava/util/List;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, v1}, Lcom/mxtech/videoplayer/list/MediaListFragment;->X1(Ljava/util/List;)V

    .line 28
    .line 29
    .line 30
    iget-object v2, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;->A:Lcom/mxtech/videoplayer/list/a;

    .line 31
    .line 32
    if-eqz v2, :cond_0

    .line 33
    .line 34
    invoke-virtual {v2, v1}, Lcom/mxtech/videoplayer/list/a;->w(Ljava/util/List;)V

    .line 35
    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_0
    invoke-virtual {v0}, Lcom/mxtech/videoplayer/list/MediaListFragment;->d2()Lcom/mxtech/videoplayer/list/a;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    iput-object v1, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;->A:Lcom/mxtech/videoplayer/list/a;

    .line 43
    .line 44
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->z0:Lcom/mxtech/videoplayer/drawerlayout/NavigationDrawerContentBase;

    .line 45
    .line 46
    if-eqz v0, :cond_5

    .line 47
    .line 48
    const/16 v1, 0x8

    .line 49
    .line 50
    :try_start_0
    sget-boolean v2, Lcom/mxtech/videoplayer/usb/a;->b:Z

    .line 51
    .line 52
    iget-object v0, v0, Lcom/mxtech/videoplayer/drawerlayout/NavigationDrawerContentBase;->q:Landroid/view/View;

    .line 53
    .line 54
    if-nez v0, :cond_2

    .line 55
    .line 56
    goto :goto_2

    .line 57
    :cond_2
    if-eqz v2, :cond_3

    .line 58
    .line 59
    const/4 v2, 0x0

    .line 60
    goto :goto_1

    .line 61
    :cond_3
    const/16 v2, 0x8

    .line 62
    .line 63
    :goto_1
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 64
    .line 65
    .line 66
    goto :goto_2

    .line 67
    :catch_0
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->z0:Lcom/mxtech/videoplayer/drawerlayout/NavigationDrawerContentBase;

    .line 68
    .line 69
    iget-object v0, v0, Lcom/mxtech/videoplayer/drawerlayout/NavigationDrawerContentBase;->q:Landroid/view/View;

    .line 70
    .line 71
    if-nez v0, :cond_4

    .line 72
    .line 73
    goto :goto_2

    .line 74
    :cond_4
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 75
    .line 76
    .line 77
    :cond_5
    :goto_2
    return-void
.end method

.method public Z2()V
    .locals 3

    .line 1
    sget-object v0, LlV;->y:LlV;

    .line 2
    .line 3
    invoke-virtual {v0}, LlV;->j()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x0

    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    invoke-virtual {p0, v1}, Lcom/mxtech/videoplayer/a;->S2(Z)V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :cond_0
    iget-object v0, p0, Lzx0;->H:Landroidx/appcompat/widget/Toolbar;

    .line 15
    .line 16
    if-nez v0, :cond_1

    .line 17
    .line 18
    return-void

    .line 19
    :cond_1
    iget-object v0, p0, Lcom/mxtech/videoplayer/ActivityList;->f0:Landroidx/fragment/app/FragmentManager;

    .line 20
    .line 21
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->F()I

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    if-lez v0, :cond_3

    .line 26
    .line 27
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->C0:Landroid/graphics/drawable/Drawable;

    .line 28
    .line 29
    if-eqz v0, :cond_2

    .line 30
    .line 31
    iget-object v2, p0, Lzx0;->H:Landroidx/appcompat/widget/Toolbar;

    .line 32
    .line 33
    invoke-virtual {v2, v0}, Landroidx/appcompat/widget/Toolbar;->setNavigationIcon(Landroid/graphics/drawable/Drawable;)V

    .line 34
    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_2
    iget-object v0, p0, Lzx0;->H:Landroidx/appcompat/widget/Toolbar;

    .line 38
    .line 39
    const v2, 0x7f080599

    .line 40
    .line 41
    .line 42
    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/Toolbar;->setNavigationIcon(I)V

    .line 43
    .line 44
    .line 45
    :goto_0
    invoke-virtual {p0, v1}, Lcom/mxtech/videoplayer/a;->S2(Z)V

    .line 46
    .line 47
    .line 48
    goto :goto_1

    .line 49
    :cond_3
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->C0:Landroid/graphics/drawable/Drawable;

    .line 50
    .line 51
    if-nez v0, :cond_4

    .line 52
    .line 53
    iget-object v0, p0, Lzx0;->H:Landroidx/appcompat/widget/Toolbar;

    .line 54
    .line 55
    invoke-virtual {v0}, Landroidx/appcompat/widget/Toolbar;->getNavigationIcon()Landroid/graphics/drawable/Drawable;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    iput-object v0, p0, Lcom/mxtech/videoplayer/a;->C0:Landroid/graphics/drawable/Drawable;

    .line 60
    .line 61
    :cond_4
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/a;->M2()V

    .line 62
    .line 63
    .line 64
    const/4 v0, 0x1

    .line 65
    invoke-virtual {p0, v0}, Lcom/mxtech/videoplayer/a;->S2(Z)V

    .line 66
    .line 67
    .line 68
    :goto_1
    iget-object v0, p0, Lzx0;->H:Landroidx/appcompat/widget/Toolbar;

    .line 69
    .line 70
    new-instance v1, Lcom/mxtech/videoplayer/a$c;

    .line 71
    .line 72
    invoke-direct {v1, p0}, Lcom/mxtech/videoplayer/a$c;-><init>(Lcom/mxtech/videoplayer/a;)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/Toolbar;->setNavigationOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 76
    .line 77
    .line 78
    return-void
.end method

.method public b2(Landroid/view/MenuItem;)Z
    .locals 6

    .line 1
    const v0, 0x7f0d00b9

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    .line 5
    .line 6
    .line 7
    move-result v1

    .line 8
    const/4 v2, 0x1

    .line 9
    if-nez v1, :cond_d

    .line 10
    .line 11
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    const v3, 0x7f0a0042

    .line 16
    .line 17
    .line 18
    if-ne v1, v3, :cond_0

    .line 19
    .line 20
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/a;->N2()V

    .line 21
    .line 22
    .line 23
    return v2

    .line 24
    :cond_0
    invoke-static {}, Lp3;->b()Z

    .line 25
    .line 26
    .line 27
    move-result v3

    .line 28
    if-nez v3, :cond_3

    .line 29
    .line 30
    const v3, 0x7f0a02b3

    .line 31
    .line 32
    .line 33
    if-eq v1, v3, :cond_3

    .line 34
    .line 35
    invoke-virtual {p0}, Landroidx/fragment/app/m;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    if-eqz p1, :cond_2

    .line 40
    .line 41
    const-string v0, "ManageAllFilePermissionDialogMini"

    .line 42
    .line 43
    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentManager;->D(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    .line 44
    .line 45
    .line 46
    move-result-object v1

    .line 47
    instance-of v3, v1, LMV;

    .line 48
    .line 49
    if-eqz v3, :cond_1

    .line 50
    .line 51
    check-cast v1, LMV;

    .line 52
    .line 53
    invoke-virtual {v1}, LMV;->O1()V

    .line 54
    .line 55
    .line 56
    :cond_1
    new-instance v1, LMV;

    .line 57
    .line 58
    invoke-direct {v1}, LMV;-><init>()V

    .line 59
    .line 60
    .line 61
    new-instance v3, Landroid/os/Bundle;

    .line 62
    .line 63
    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 64
    .line 65
    .line 66
    const-string v4, "PARAM_FROM"

    .line 67
    .line 68
    const-string v5, "sidebar popup"

    .line 69
    .line 70
    invoke-virtual {v3, v4, v5}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {v1, v3}, Landroidx/fragment/app/Fragment;->setArguments(Landroid/os/Bundle;)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {v1, p1, v0}, LMV;->N1(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    invoke-static {v5}, Lqp;->L(Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    :cond_2
    return v2

    .line 83
    :cond_3
    const v3, 0x7f0a04e4

    .line 84
    .line 85
    .line 86
    if-ne v1, v3, :cond_4

    .line 87
    .line 88
    invoke-virtual {p0, v2}, Lcom/mxtech/videoplayer/a;->E2(I)Z

    .line 89
    .line 90
    .line 91
    goto/16 :goto_2

    .line 92
    .line 93
    :cond_4
    const v3, 0x7f0a05e7

    .line 94
    .line 95
    .line 96
    if-ne v1, v3, :cond_5

    .line 97
    .line 98
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/ActivityList;->B2()Landroidx/fragment/app/Fragment;

    .line 99
    .line 100
    .line 101
    move-result-object p1

    .line 102
    check-cast p1, Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 103
    .line 104
    if-eqz p1, :cond_d

    .line 105
    .line 106
    invoke-virtual {p1}, Lcom/mxtech/videoplayer/list/MediaListFragment;->j2()V

    .line 107
    .line 108
    .line 109
    goto/16 :goto_2

    .line 110
    .line 111
    :cond_5
    const v3, 0x7f0a05c0

    .line 112
    .line 113
    .line 114
    if-eq v1, v3, :cond_7

    .line 115
    .line 116
    const v3, 0x7f0a05bf

    .line 117
    .line 118
    .line 119
    if-ne v1, v3, :cond_6

    .line 120
    .line 121
    goto :goto_0

    .line 122
    :cond_6
    invoke-super {p0, p1}, Lcom/mxtech/videoplayer/ActivityList;->b2(Landroid/view/MenuItem;)Z

    .line 123
    .line 124
    .line 125
    move-result p1

    .line 126
    return p1

    .line 127
    :cond_7
    :goto_0
    sget-object p1, LlV;->y:LlV;

    .line 128
    .line 129
    invoke-static {p1}, Lbe0;->b(LlV;)Landroid/content/SharedPreferences;

    .line 130
    .line 131
    .line 132
    move-result-object p1

    .line 133
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 134
    .line 135
    .line 136
    move-result-object p1

    .line 137
    const-string v1, "key_options_view_menu_inside_show"

    .line 138
    .line 139
    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 140
    .line 141
    .line 142
    move-result-object p1

    .line 143
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 144
    .line 145
    .line 146
    iget-object p1, p0, Lcom/mxtech/videoplayer/a;->D0:Lw7;

    .line 147
    .line 148
    if-nez p1, :cond_9

    .line 149
    .line 150
    new-instance p1, Lw7;

    .line 151
    .line 152
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 153
    .line 154
    .line 155
    new-instance v1, Ljava/lang/ref/WeakReference;

    .line 156
    .line 157
    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 158
    .line 159
    .line 160
    iput-object v1, p1, Lw7;->d:Ljava/lang/Object;

    .line 161
    .line 162
    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 163
    .line 164
    .line 165
    move-result-object v3

    .line 166
    check-cast v3, Landroid/content/Context;

    .line 167
    .line 168
    if-eqz v3, :cond_8

    .line 169
    .line 170
    new-instance v3, Lp90;

    .line 171
    .line 172
    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 173
    .line 174
    .line 175
    move-result-object v1

    .line 176
    check-cast v1, Landroid/content/Context;

    .line 177
    .line 178
    invoke-direct {v3, v1}, Lp90;-><init>(Landroid/content/Context;)V

    .line 179
    .line 180
    .line 181
    iput-object v3, p1, Lw7;->e:Ljava/lang/Object;

    .line 182
    .line 183
    iput v0, v3, Lk90;->e:I

    .line 184
    .line 185
    invoke-virtual {v3}, Lk90;->b()V

    .line 186
    .line 187
    .line 188
    :cond_8
    iput-object p1, p0, Lcom/mxtech/videoplayer/a;->D0:Lw7;

    .line 189
    .line 190
    :cond_9
    iget-object p1, p0, Lcom/mxtech/videoplayer/a;->D0:Lw7;

    .line 191
    .line 192
    iget-object v1, p1, Lw7;->e:Ljava/lang/Object;

    .line 193
    .line 194
    check-cast v1, Lp90;

    .line 195
    .line 196
    if-nez v1, :cond_c

    .line 197
    .line 198
    iget-object v1, p1, Lw7;->d:Ljava/lang/Object;

    .line 199
    .line 200
    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 201
    .line 202
    const/4 v3, 0x0

    .line 203
    if-eqz v1, :cond_a

    .line 204
    .line 205
    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 206
    .line 207
    .line 208
    move-result-object v4

    .line 209
    check-cast v4, Landroid/content/Context;

    .line 210
    .line 211
    goto :goto_1

    .line 212
    :cond_a
    move-object v4, v3

    .line 213
    :goto_1
    if-eqz v4, :cond_c

    .line 214
    .line 215
    new-instance v4, Lp90;

    .line 216
    .line 217
    if-eqz v1, :cond_b

    .line 218
    .line 219
    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 220
    .line 221
    .line 222
    move-result-object v1

    .line 223
    move-object v3, v1

    .line 224
    check-cast v3, Landroid/content/Context;

    .line 225
    .line 226
    :cond_b
    invoke-direct {v4, v3}, Lp90;-><init>(Landroid/content/Context;)V

    .line 227
    .line 228
    .line 229
    iput-object v4, p1, Lw7;->e:Ljava/lang/Object;

    .line 230
    .line 231
    iput v0, v4, Lk90;->e:I

    .line 232
    .line 233
    invoke-virtual {v4}, Lk90;->b()V

    .line 234
    .line 235
    .line 236
    :cond_c
    iget-object p1, p1, Lw7;->e:Ljava/lang/Object;

    .line 237
    .line 238
    check-cast p1, Lp90;

    .line 239
    .line 240
    invoke-virtual {p1}, Lk90;->b()V

    .line 241
    .line 242
    .line 243
    sget-object p1, Lay0;->a:Ljava/lang/String;

    .line 244
    .line 245
    :cond_d
    :goto_2
    return v2
.end method

.method public final c1(Lcom/mxtech/media/service/a;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->I0:LGX;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, LGX;->c1(Lcom/mxtech/media/service/a;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3

    .line 1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    new-instance v1, Ljava/lang/StringBuilder;

    .line 6
    .line 7
    const-string v2, "KeyEvent: action="

    .line 8
    .line 9
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    const-string v2, " keyCode="

    .line 20
    .line 21
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    const-string v2, " repeat="

    .line 28
    .line 29
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    .line 33
    .line 34
    .line 35
    move-result v2

    .line 36
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    const-string v2, "MX.List.Media"

    .line 44
    .line 45
    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    .line 47
    .line 48
    const/16 v1, 0x66

    .line 49
    .line 50
    const/4 v2, 0x1

    .line 51
    if-ne v0, v1, :cond_1

    .line 52
    .line 53
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    .line 54
    .line 55
    .line 56
    move-result p1

    .line 57
    if-ne p1, v2, :cond_0

    .line 58
    .line 59
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/ActivityList;->B2()Landroidx/fragment/app/Fragment;

    .line 60
    .line 61
    .line 62
    move-result-object p1

    .line 63
    check-cast p1, Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 64
    .line 65
    if-eqz p1, :cond_0

    .line 66
    .line 67
    invoke-virtual {p1}, Lcom/mxtech/videoplayer/list/MediaListFragment;->j2()V

    .line 68
    .line 69
    .line 70
    :cond_0
    return v2

    .line 71
    :cond_1
    const/16 v1, 0x67

    .line 72
    .line 73
    if-ne v0, v1, :cond_3

    .line 74
    .line 75
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    .line 76
    .line 77
    .line 78
    move-result p1

    .line 79
    if-ne p1, v2, :cond_2

    .line 80
    .line 81
    invoke-virtual {p0, v2}, Lcom/mxtech/videoplayer/a;->E2(I)Z

    .line 82
    .line 83
    .line 84
    :cond_2
    return v2

    .line 85
    :cond_3
    invoke-super {p0, p1}, Lcom/mxtech/videoplayer/ActivityList;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 86
    .line 87
    .line 88
    move-result p1

    .line 89
    return p1
.end method

.method public f0()V
    .locals 1

    .line 1
    const-string v0, "naviDrawer"

    .line 2
    .line 3
    invoke-static {p0, v0}, Lcom/mxtech/videoplayer/smb/ActivityRemoteList;->e2(Landroid/content/Context;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final h1(Landroid/view/KeyEvent;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/16 v1, 0x4f

    .line 6
    .line 7
    if-eq v0, v1, :cond_0

    .line 8
    .line 9
    const/16 v1, 0x55

    .line 10
    .line 11
    if-eq v0, v1, :cond_0

    .line 12
    .line 13
    const/16 v1, 0x7e

    .line 14
    .line 15
    if-eq v0, v1, :cond_0

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    .line 19
    .line 20
    .line 21
    move-result p1

    .line 22
    const/4 v0, 0x1

    .line 23
    if-ne p1, v0, :cond_1

    .line 24
    .line 25
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/ActivityList;->B2()Landroidx/fragment/app/Fragment;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    check-cast p1, Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 30
    .line 31
    if-eqz p1, :cond_1

    .line 32
    .line 33
    invoke-virtual {p1}, Lcom/mxtech/videoplayer/list/MediaListFragment;->j2()V

    .line 34
    .line 35
    .line 36
    :cond_1
    :goto_0
    return-void
.end method

.method public final handleMessage(Landroid/os/Message;)Z
    .locals 1

    .line 1
    iget p1, p1, Landroid/os/Message;->what:I

    .line 2
    .line 3
    const/16 v0, 0x64

    .line 4
    .line 5
    if-ne p1, v0, :cond_1

    .line 6
    .line 7
    iget-object p1, p0, Lcom/mxtech/videoplayer/a;->G0:Lcom/mxtech/videoplayer/a$f;

    .line 8
    .line 9
    if-nez p1, :cond_0

    .line 10
    .line 11
    iget-boolean p1, p0, LhV;->E:Z

    .line 12
    .line 13
    if-eqz p1, :cond_0

    .line 14
    .line 15
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/ActivityList;->B2()Landroidx/fragment/app/Fragment;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    check-cast p1, Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 20
    .line 21
    if-eqz p1, :cond_0

    .line 22
    .line 23
    invoke-virtual {p1}, Lcom/mxtech/videoplayer/list/MediaListFragment;->K1()V

    .line 24
    .line 25
    .line 26
    :cond_0
    const/4 p1, 0x1

    .line 27
    return p1

    .line 28
    :cond_1
    const/4 p1, 0x0

    .line 29
    return p1
.end method

.method public final j()Lcom/m/x/player/pandora/common/fromstack/FromStack;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->q0:Lcom/m/x/player/pandora/common/fromstack/FromStack;

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-static {v0}, LAq;->i(Landroid/content/Intent;)Lcom/m/x/player/pandora/common/fromstack/FromStack;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    iput-object v0, p0, Lcom/mxtech/videoplayer/a;->q0:Lcom/m/x/player/pandora/common/fromstack/FromStack;

    .line 14
    .line 15
    const-string v1, "HomePage"

    .line 16
    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    invoke-static {v1, v1, v1}, Lcom/m/x/player/pandora/common/fromstack/From;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/m/x/player/pandora/common/fromstack/From;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    invoke-virtual {v0, v1}, Lcom/m/x/player/pandora/common/fromstack/FromStack;->i(Lcom/m/x/player/pandora/common/fromstack/From;)Lcom/m/x/player/pandora/common/fromstack/FromStack;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    iput-object v0, p0, Lcom/mxtech/videoplayer/a;->q0:Lcom/m/x/player/pandora/common/fromstack/FromStack;

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_0
    invoke-static {v1, v1, v1}, Lcom/m/x/player/pandora/common/fromstack/From;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/m/x/player/pandora/common/fromstack/From;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    invoke-static {v0}, LAq;->p(Lcom/m/x/player/pandora/common/fromstack/From;)Lcom/m/x/player/pandora/common/fromstack/FromStack;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    iput-object v0, p0, Lcom/mxtech/videoplayer/a;->q0:Lcom/m/x/player/pandora/common/fromstack/FromStack;

    .line 39
    .line 40
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->q0:Lcom/m/x/player/pandora/common/fromstack/FromStack;

    .line 41
    .line 42
    return-object v0
.end method

.method public final k2()Landroid/view/View;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/mxtech/videoplayer/ActivityList;->g0:Landroid/view/ViewGroup;

    .line 2
    .line 3
    return-object v0
.end method

.method public m1()V
    .locals 10

    .line 1
    new-instance v0, LAF;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p0}, Lcom/mxtech/videoplayer/drawerlayout/dialog/AppThemeBaseDialog;->a(Landroid/content/Context;)V

    .line 7
    .line 8
    .line 9
    iput-object p0, v0, LAF;->x:Lcom/mxtech/videoplayer/a;

    .line 10
    .line 11
    iget-object v1, v0, Lcom/mxtech/videoplayer/drawerlayout/dialog/AppThemeBaseDialog;->d:LRj;

    .line 12
    .line 13
    if-eqz v1, :cond_0

    .line 14
    .line 15
    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    if-eqz v1, :cond_0

    .line 20
    .line 21
    goto/16 :goto_3

    .line 22
    .line 23
    :cond_0
    iget-object v4, v0, Lcom/mxtech/videoplayer/drawerlayout/dialog/AppThemeBaseDialog;->q:Landroid/content/Context;

    .line 24
    .line 25
    const-class v1, Landroid/app/Activity;

    .line 26
    .line 27
    invoke-static {v4, v1}, Lcom/mxtech/app/Apps;->e(Landroid/content/Context;Ljava/lang/Class;)Landroid/app/Activity;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    if-eqz v1, :cond_1

    .line 32
    .line 33
    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    .line 34
    .line 35
    .line 36
    move-result v1

    .line 37
    if-eqz v1, :cond_1

    .line 38
    .line 39
    goto/16 :goto_3

    .line 40
    .line 41
    :cond_1
    iget-object v1, v0, Lcom/mxtech/videoplayer/drawerlayout/dialog/AppThemeBaseDialog;->p:[I

    .line 42
    .line 43
    const/4 v8, 0x2

    .line 44
    const/4 v9, 0x0

    .line 45
    if-eqz v1, :cond_2

    .line 46
    .line 47
    move-object v5, v1

    .line 48
    const/4 v3, 0x0

    .line 49
    goto :goto_0

    .line 50
    :cond_2
    sget-object v1, Lcom/mxtech/videoplayer/drawerlayout/dialog/AppThemeBaseDialog;->r:[I

    .line 51
    .line 52
    move-object v5, v1

    .line 53
    const/4 v3, 0x2

    .line 54
    :goto_0
    new-instance v1, LRj;

    .line 55
    .line 56
    iget-object v6, v0, Lcom/mxtech/videoplayer/drawerlayout/dialog/AppThemeBaseDialog;->e:[I

    .line 57
    .line 58
    iget-object v7, v0, Lcom/mxtech/videoplayer/drawerlayout/dialog/AppThemeBaseDialog;->k:[[I

    .line 59
    .line 60
    move-object v2, v1

    .line 61
    invoke-direct/range {v2 .. v7}, LRj;-><init>(ILandroid/content/Context;[I[I[[I)V

    .line 62
    .line 63
    .line 64
    iput-object v1, v0, Lcom/mxtech/videoplayer/drawerlayout/dialog/AppThemeBaseDialog;->d:LRj;

    .line 65
    .line 66
    iget-object v2, v0, Lcom/mxtech/videoplayer/drawerlayout/dialog/AppThemeBaseDialog;->n:Ljava/lang/String;

    .line 67
    .line 68
    if-eqz v2, :cond_3

    .line 69
    .line 70
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/d;->setTitle(Ljava/lang/CharSequence;)V

    .line 71
    .line 72
    .line 73
    :cond_3
    sget v1, Lcom/mxtech/videoplayer/drawerlayout/dialog/AppThemeBaseDialog;->t:I

    .line 74
    .line 75
    if-ltz v1, :cond_4

    .line 76
    .line 77
    iget-object v2, v0, Lcom/mxtech/videoplayer/drawerlayout/dialog/AppThemeBaseDialog;->d:LRj;

    .line 78
    .line 79
    iput v1, v2, LRj;->D:I

    .line 80
    .line 81
    :cond_4
    iget-object v1, v0, Lcom/mxtech/videoplayer/drawerlayout/dialog/AppThemeBaseDialog;->d:LRj;

    .line 82
    .line 83
    iput-object v0, v1, LRj;->t:LRj$c;

    .line 84
    .line 85
    iget-object v2, v0, Lcom/mxtech/videoplayer/drawerlayout/dialog/AppThemeBaseDialog;->k:[[I

    .line 86
    .line 87
    if-eqz v2, :cond_5

    .line 88
    .line 89
    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 90
    .line 91
    .line 92
    goto :goto_1

    .line 93
    :cond_5
    invoke-static {}, LlV;->k()Landroid/content/ContextWrapper;

    .line 94
    .line 95
    .line 96
    move-result-object v2

    .line 97
    const v3, 0x104000a

    .line 98
    .line 99
    .line 100
    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object v2

    .line 104
    const/4 v3, -0x1

    .line 105
    invoke-virtual {v1, v3, v2, v0}, Landroidx/appcompat/app/d;->m(ILjava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    .line 106
    .line 107
    .line 108
    iget-object v1, v0, Lcom/mxtech/videoplayer/drawerlayout/dialog/AppThemeBaseDialog;->d:LRj;

    .line 109
    .line 110
    invoke-static {}, LlV;->k()Landroid/content/ContextWrapper;

    .line 111
    .line 112
    .line 113
    move-result-object v2

    .line 114
    const/high16 v3, 0x1040000

    .line 115
    .line 116
    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object v2

    .line 120
    const/4 v3, -0x2

    .line 121
    const/4 v4, 0x0

    .line 122
    invoke-virtual {v1, v3, v2, v4}, Landroidx/appcompat/app/d;->m(ILjava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    .line 123
    .line 124
    .line 125
    :goto_1
    iget-object v1, v0, Lcom/mxtech/videoplayer/drawerlayout/dialog/AppThemeBaseDialog;->d:LRj;

    .line 126
    .line 127
    iget-object v1, v1, LRj;->r:Landroid/view/View;

    .line 128
    .line 129
    const v2, 0x7f0a0329

    .line 130
    .line 131
    .line 132
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 133
    .line 134
    .line 135
    move-result-object v1

    .line 136
    check-cast v1, Landroid/view/ViewGroup;

    .line 137
    .line 138
    iget-object v2, v0, Lcom/mxtech/videoplayer/drawerlayout/dialog/AppThemeBaseDialog;->q:Landroid/content/Context;

    .line 139
    .line 140
    const-string v3, "layout_inflater"

    .line 141
    .line 142
    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 143
    .line 144
    .line 145
    move-result-object v2

    .line 146
    check-cast v2, Landroid/view/LayoutInflater;

    .line 147
    .line 148
    const v3, 0x7f0d021f

    .line 149
    .line 150
    .line 151
    invoke-virtual {v2, v3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 152
    .line 153
    .line 154
    move-result-object v1

    .line 155
    const v2, 0x7f0a044e

    .line 156
    .line 157
    .line 158
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 159
    .line 160
    .line 161
    move-result-object v2

    .line 162
    check-cast v2, Landroid/widget/CheckBox;

    .line 163
    .line 164
    iput-object v2, v0, LAF;->A:Landroid/widget/CheckBox;

    .line 165
    .line 166
    sget v3, LV90;->j:I

    .line 167
    .line 168
    and-int/2addr v3, v8

    .line 169
    const/4 v4, 0x1

    .line 170
    if-eqz v3, :cond_6

    .line 171
    .line 172
    const/4 v9, 0x1

    .line 173
    :cond_6
    invoke-virtual {v2, v9}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 174
    .line 175
    .line 176
    iget-object v2, v0, LAF;->A:Landroid/widget/CheckBox;

    .line 177
    .line 178
    invoke-virtual {v2, v0}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 179
    .line 180
    .line 181
    const v2, 0x7f0a01eb

    .line 182
    .line 183
    .line 184
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 185
    .line 186
    .line 187
    move-result-object v1

    .line 188
    check-cast v1, Landroid/widget/CheckBox;

    .line 189
    .line 190
    iput-object v1, v0, LAF;->z:Landroid/widget/CheckBox;

    .line 191
    .line 192
    sget-boolean v2, Lvs;->g:Z

    .line 193
    .line 194
    if-eqz v2, :cond_7

    .line 195
    .line 196
    const/16 v2, 0x8

    .line 197
    .line 198
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 199
    .line 200
    .line 201
    goto :goto_2

    .line 202
    :cond_7
    sget-object v2, LlV;->A:LM90;

    .line 203
    .line 204
    iget-object v2, v2, LM90;->d:Landroid/content/SharedPreferences;

    .line 205
    .line 206
    const-string v3, "list.colorize_notification_bar"

    .line 207
    .line 208
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 209
    .line 210
    .line 211
    move-result v2

    .line 212
    invoke-virtual {v1, v2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 213
    .line 214
    .line 215
    iget-object v1, v0, LAF;->z:Landroid/widget/CheckBox;

    .line 216
    .line 217
    invoke-virtual {v1, v0}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 218
    .line 219
    .line 220
    :goto_2
    iget-object v1, v0, Lcom/mxtech/videoplayer/drawerlayout/dialog/AppThemeBaseDialog;->d:LRj;

    .line 221
    .line 222
    invoke-virtual {v1, v4}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 223
    .line 224
    .line 225
    iget-object v1, v0, Lcom/mxtech/videoplayer/drawerlayout/dialog/AppThemeBaseDialog;->d:LRj;

    .line 226
    .line 227
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 228
    .line 229
    .line 230
    iget-object v0, v0, Lcom/mxtech/videoplayer/drawerlayout/dialog/AppThemeBaseDialog;->d:LRj;

    .line 231
    .line 232
    invoke-static {v0}, Lc6;->w(Landroid/app/Dialog;)V

    .line 233
    .line 234
    .line 235
    :goto_3
    return-void
.end method

.method public final synthetic o()V
    .locals 0

    .line 1
    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 8

    .line 1
    invoke-super {p0, p1, p2, p3}, Lcom/mxtech/videoplayer/ActivityList;->onActivityResult(IILandroid/content/Intent;)V

    .line 2
    .line 3
    .line 4
    const/16 v0, 0x9b

    .line 5
    .line 6
    const/4 v1, 0x1

    .line 7
    if-ne p1, v0, :cond_0

    .line 8
    .line 9
    invoke-virtual {p0}, Landroidx/fragment/app/m;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-static {v0}, LLV;->O1(Landroidx/fragment/app/FragmentManager;)Z

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0, v1}, Lcom/mxtech/videoplayer/a;->S2(Z)V

    .line 17
    .line 18
    .line 19
    :cond_0
    const/16 v0, 0x64

    .line 20
    .line 21
    if-ne p1, v0, :cond_c

    .line 22
    .line 23
    const/4 p1, -0x1

    .line 24
    if-ne p2, p1, :cond_c

    .line 25
    .line 26
    if-eqz p3, :cond_c

    .line 27
    .line 28
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/ActivityList;->B2()Landroidx/fragment/app/Fragment;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    check-cast p1, Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 33
    .line 34
    invoke-virtual {p1}, Lcom/mxtech/videoplayer/list/MediaListFragment;->O1()V

    .line 35
    .line 36
    .line 37
    const-string p1, "param_path"

    .line 38
    .line 39
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    const-string p2, "is_move"

    .line 44
    .line 45
    const/4 v0, 0x0

    .line 46
    invoke-virtual {p3, p2, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    .line 47
    .line 48
    .line 49
    move-result p2

    .line 50
    if-eqz p1, :cond_c

    .line 51
    .line 52
    iget-object p3, p0, Lcom/mxtech/videoplayer/a;->F0:[LLw;

    .line 53
    .line 54
    if-eqz p3, :cond_c

    .line 55
    .line 56
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/ActivityList;->B2()Landroidx/fragment/app/Fragment;

    .line 57
    .line 58
    .line 59
    move-result-object p3

    .line 60
    check-cast p3, Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 61
    .line 62
    iget-object v2, p0, Lcom/mxtech/videoplayer/a;->F0:[LLw;

    .line 63
    .line 64
    if-eqz v2, :cond_b

    .line 65
    .line 66
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 67
    .line 68
    .line 69
    array-length v3, v2

    .line 70
    if-eqz v3, :cond_b

    .line 71
    .line 72
    aget-object v3, v2, v0

    .line 73
    .line 74
    invoke-virtual {v3}, LLw;->l()Lcom/mxtech/media/directory/MediaFile;

    .line 75
    .line 76
    .line 77
    move-result-object v3

    .line 78
    if-nez v3, :cond_1

    .line 79
    .line 80
    goto/16 :goto_2

    .line 81
    .line 82
    :cond_1
    aget-object v3, v2, v0

    .line 83
    .line 84
    invoke-virtual {v3}, LLw;->l()Lcom/mxtech/media/directory/MediaFile;

    .line 85
    .line 86
    .line 87
    move-result-object v3

    .line 88
    invoke-virtual {v3}, Lcom/mxtech/media/directory/MediaFile;->i()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v3

    .line 92
    if-nez v3, :cond_2

    .line 93
    .line 94
    goto/16 :goto_2

    .line 95
    .line 96
    :cond_2
    if-eqz p2, :cond_3

    .line 97
    .line 98
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 99
    .line 100
    .line 101
    move-result v3

    .line 102
    if-eqz v3, :cond_3

    .line 103
    .line 104
    goto/16 :goto_2

    .line 105
    .line 106
    :cond_3
    array-length v3, v2

    .line 107
    const/4 v4, 0x0

    .line 108
    :goto_0
    if-ge v4, v3, :cond_6

    .line 109
    .line 110
    aget-object v5, v2, v4

    .line 111
    .line 112
    instance-of v6, v5, LAt;

    .line 113
    .line 114
    if-eqz v6, :cond_4

    .line 115
    .line 116
    move-object v7, v5

    .line 117
    check-cast v7, LAt;

    .line 118
    .line 119
    iget-object v7, v7, LAt;->B:Lcom/mxtech/media/directory/MediaFile;

    .line 120
    .line 121
    iget-object v7, v7, Lcom/mxtech/media/directory/MediaFile;->d:Ljava/lang/String;

    .line 122
    .line 123
    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 124
    .line 125
    .line 126
    move-result v7

    .line 127
    if-eqz v7, :cond_4

    .line 128
    .line 129
    goto/16 :goto_2

    .line 130
    .line 131
    :cond_4
    if-eqz v6, :cond_5

    .line 132
    .line 133
    check-cast v5, LAt;

    .line 134
    .line 135
    iget-object v6, v5, LAt;->B:Lcom/mxtech/media/directory/MediaFile;

    .line 136
    .line 137
    iget-object v6, v6, Lcom/mxtech/media/directory/MediaFile;->d:Ljava/lang/String;

    .line 138
    .line 139
    invoke-virtual {p1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 140
    .line 141
    .line 142
    move-result v6

    .line 143
    if-eqz v6, :cond_5

    .line 144
    .line 145
    iget-object v5, v5, LAt;->B:Lcom/mxtech/media/directory/MediaFile;

    .line 146
    .line 147
    iget-object v5, v5, Lcom/mxtech/media/directory/MediaFile;->d:Ljava/lang/String;

    .line 148
    .line 149
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 150
    .line 151
    .line 152
    move-result v5

    .line 153
    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    .line 154
    .line 155
    .line 156
    move-result v5

    .line 157
    const/16 v6, 0x2f

    .line 158
    .line 159
    if-ne v5, v6, :cond_5

    .line 160
    .line 161
    goto :goto_2

    .line 162
    :cond_5
    add-int/lit8 v4, v4, 0x1

    .line 163
    .line 164
    goto :goto_0

    .line 165
    :cond_6
    iget-object v3, p3, Lcom/mxtech/videoplayer/list/MediaListFragment;->n:Lcom/mxtech/videoplayer/a;

    .line 166
    .line 167
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 168
    .line 169
    .line 170
    iget-object v4, v3, Lcom/mxtech/videoplayer/ActivityList;->f0:Landroidx/fragment/app/FragmentManager;

    .line 171
    .line 172
    invoke-virtual {v4}, Landroidx/fragment/app/FragmentManager;->F()I

    .line 173
    .line 174
    .line 175
    move-result v4

    .line 176
    if-gtz v4, :cond_7

    .line 177
    .line 178
    const/4 v0, 0x1

    .line 179
    :cond_7
    invoke-virtual {v3, v0}, Lcom/mxtech/videoplayer/a;->S2(Z)V

    .line 180
    .line 181
    .line 182
    new-instance v0, LwX;

    .line 183
    .line 184
    invoke-direct {v0, p3, p1, v2, p2}, LwX;-><init>(Lcom/mxtech/videoplayer/list/MediaListFragment;Ljava/lang/String;[LLw;Z)V

    .line 185
    .line 186
    .line 187
    invoke-static {p1}, LZA;->d(Ljava/lang/String;)Z

    .line 188
    .line 189
    .line 190
    move-result v3

    .line 191
    if-eqz v3, :cond_9

    .line 192
    .line 193
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 194
    .line 195
    const/16 v4, 0x1e

    .line 196
    .line 197
    if-ge v3, v4, :cond_9

    .line 198
    .line 199
    iget-object v3, p3, Lcom/mxtech/videoplayer/list/MediaListFragment;->n:Lcom/mxtech/videoplayer/a;

    .line 200
    .line 201
    invoke-static {v3}, LLp0;->a(Landroid/content/Context;)Landroid/net/Uri;

    .line 202
    .line 203
    .line 204
    move-result-object v3

    .line 205
    if-eqz v3, :cond_8

    .line 206
    .line 207
    invoke-static {}, Lnu;->c()Lnu;

    .line 208
    .line 209
    .line 210
    move-result-object v3

    .line 211
    invoke-virtual {v3, p1}, Lnu;->b(Ljava/lang/String;)Lmu;

    .line 212
    .line 213
    .line 214
    move-result-object v3

    .line 215
    if-eqz v3, :cond_8

    .line 216
    .line 217
    invoke-virtual {v3}, Lmu;->a()Z

    .line 218
    .line 219
    .line 220
    move-result v3

    .line 221
    if-eqz v3, :cond_8

    .line 222
    .line 223
    goto :goto_1

    .line 224
    :cond_8
    iget-object p1, p3, Lcom/mxtech/videoplayer/list/MediaListFragment;->n:Lcom/mxtech/videoplayer/a;

    .line 225
    .line 226
    invoke-virtual {p1, v1, v1, v0}, Lcom/mxtech/videoplayer/d;->s2(IILcom/mxtech/videoplayer/d$g;)V

    .line 227
    .line 228
    .line 229
    goto :goto_3

    .line 230
    :cond_9
    :goto_1
    if-eqz p2, :cond_a

    .line 231
    .line 232
    iget-object p2, p3, Lcom/mxtech/videoplayer/list/MediaListFragment;->r:LUd;

    .line 233
    .line 234
    iget-object p3, p3, Lcom/mxtech/videoplayer/list/MediaListFragment;->n:Lcom/mxtech/videoplayer/a;

    .line 235
    .line 236
    invoke-virtual {p2, v2, p1, p3}, LUd;->k([LLw;Ljava/lang/String;Landroid/app/Activity;)V

    .line 237
    .line 238
    .line 239
    goto :goto_3

    .line 240
    :cond_a
    iget-object p2, p3, Lcom/mxtech/videoplayer/list/MediaListFragment;->r:LUd;

    .line 241
    .line 242
    iget-object p3, p3, Lcom/mxtech/videoplayer/list/MediaListFragment;->n:Lcom/mxtech/videoplayer/a;

    .line 243
    .line 244
    invoke-virtual {p2, v2, p1, p3}, LUd;->d([LLw;Ljava/lang/String;Landroid/app/Activity;)V

    .line 245
    .line 246
    .line 247
    goto :goto_3

    .line 248
    :cond_b
    :goto_2
    invoke-virtual {p3}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    .line 249
    .line 250
    .line 251
    move-result-object p1

    .line 252
    const p2, 0x7f1206d1

    .line 253
    .line 254
    .line 255
    invoke-static {p1, p2, v0}, Lpx0;->a(Landroid/content/Context;II)V

    .line 256
    .line 257
    .line 258
    :goto_3
    const/4 p1, 0x0

    .line 259
    iput-object p1, p0, Lcom/mxtech/videoplayer/a;->F0:[LLw;

    .line 260
    .line 261
    :cond_c
    return-void
.end method

.method public final onBackPressed()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/a;->U2()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_1

    .line 6
    .line 7
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->A0:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 8
    .line 9
    const/4 v1, 0x3

    .line 10
    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->e(I)Landroid/view/View;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    const/4 v1, 0x0

    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    invoke-static {v0}, Landroidx/drawerlayout/widget/DrawerLayout;->k(Landroid/view/View;)Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    goto :goto_0

    .line 22
    :cond_0
    const/4 v0, 0x0

    .line 23
    :goto_0
    if-eqz v0, :cond_1

    .line 24
    .line 25
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->A0:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 26
    .line 27
    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->d(Z)V

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :cond_1
    invoke-super {p0}, Lcom/mxtech/videoplayer/ActivityList;->onBackPressed()V

    .line 32
    .line 33
    .line 34
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/a;->K2()Landroid/view/View;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-ne p1, v0, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/ActivityList;->B2()Landroidx/fragment/app/Fragment;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    check-cast p1, Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 12
    .line 13
    if-eqz p1, :cond_0

    .line 14
    .line 15
    invoke-virtual {p1}, Lcom/mxtech/videoplayer/list/MediaListFragment;->j2()V

    .line 16
    .line 17
    .line 18
    :cond_0
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Lcom/mxtech/videoplayer/d;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->D0:Lw7;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    iget-object v1, v0, Lw7;->e:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v1, Lp90;

    .line 11
    .line 12
    if-eqz v1, :cond_0

    .line 13
    .line 14
    iget-object v1, v1, Lk90;->n:Landroidx/appcompat/app/d;

    .line 15
    .line 16
    if-eqz v1, :cond_0

    .line 17
    .line 18
    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    if-eqz v1, :cond_0

    .line 23
    .line 24
    iget-object v0, v0, Lw7;->e:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast v0, Lp90;

    .line 27
    .line 28
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 29
    .line 30
    .line 31
    iget v1, p1, Landroid/content/res/Configuration;->orientation:I

    .line 32
    .line 33
    invoke-virtual {v0, v1}, Lp90;->d(I)V

    .line 34
    .line 35
    .line 36
    iget v1, p1, Landroid/content/res/Configuration;->orientation:I

    .line 37
    .line 38
    invoke-virtual {v0, v1}, Lp90;->e(I)V

    .line 39
    .line 40
    .line 41
    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    .line 42
    .line 43
    invoke-virtual {v0, p1}, Lk90;->a(I)V

    .line 44
    .line 45
    .line 46
    :cond_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 1
    sget-object v0, Le2;->a:Ljava/util/WeakHashMap;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/WeakHashMap;->keySet()Ljava/util/Set;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-eqz v1, :cond_0

    .line 16
    .line 17
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    check-cast v1, Landroid/app/Activity;

    .line 22
    .line 23
    invoke-virtual {v1}, Landroid/app/Activity;->finish()V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    new-instance v1, Ljava/lang/StringBuilder;

    .line 32
    .line 33
    const-string v2, "onCreate("

    .line 34
    .line 35
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    const-string v2, ") saved:"

    .line 42
    .line 43
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    const-string v2, " intent:"

    .line 50
    .line 51
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    const-string v2, "MX.List.Media"

    .line 62
    .line 63
    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    .line 65
    .line 66
    if-eqz p1, :cond_1

    .line 67
    .line 68
    sget-boolean v1, Lcom/mxtech/videoplayer/e;->I:Z

    .line 69
    .line 70
    if-nez v1, :cond_1

    .line 71
    .line 72
    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    .line 73
    .line 74
    .line 75
    move-result-object v1

    .line 76
    check-cast v1, LlV;

    .line 77
    .line 78
    const/4 v2, 0x0

    .line 79
    invoke-virtual {v1, v2}, LlV;->m(Landroid/app/Activity;)Z

    .line 80
    .line 81
    .line 82
    :cond_1
    invoke-super {p0, p1}, Lcom/mxtech/videoplayer/ActivityList;->onCreate(Landroid/os/Bundle;)V

    .line 83
    .line 84
    .line 85
    invoke-static {}, LTq0;->b()LTq0;

    .line 86
    .line 87
    .line 88
    move-result-object v1

    .line 89
    const/4 v2, 0x0

    .line 90
    iput-boolean v2, v1, LTq0;->t:Z

    .line 91
    .line 92
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 93
    .line 94
    const/16 v3, 0x1a

    .line 95
    .line 96
    if-lt v1, v3, :cond_2

    .line 97
    .line 98
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 99
    .line 100
    .line 101
    move-result-object v1

    .line 102
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 103
    .line 104
    .line 105
    move-result-object v1

    .line 106
    invoke-static {v1}, LQ1;->f(Landroid/view/View;)V

    .line 107
    .line 108
    .line 109
    :cond_2
    sget-object v1, LlV;->y:LlV;

    .line 110
    .line 111
    check-cast v1, Lcom/mxtech/videoplayer/e;

    .line 112
    .line 113
    invoke-virtual {v1}, Lcom/mxtech/videoplayer/e;->x()LYx0;

    .line 114
    .line 115
    .line 116
    move-result-object v1

    .line 117
    iput-object v1, p0, Lcom/mxtech/videoplayer/a;->y0:LYx0;

    .line 118
    .line 119
    sget-boolean v1, Lvs;->g:Z

    .line 120
    .line 121
    if-eqz v1, :cond_3

    .line 122
    .line 123
    iput-boolean v2, p0, Lcom/mxtech/videoplayer/a;->x0:Z

    .line 124
    .line 125
    goto :goto_1

    .line 126
    :cond_3
    sget-object v1, LlV;->A:LM90;

    .line 127
    .line 128
    sget-boolean v3, Lvs;->i:Z

    .line 129
    .line 130
    iget-object v1, v1, LM90;->d:Landroid/content/SharedPreferences;

    .line 131
    .line 132
    const-string v4, "list.floating_action_button"

    .line 133
    .line 134
    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 135
    .line 136
    .line 137
    move-result v1

    .line 138
    iput-boolean v1, p0, Lcom/mxtech/videoplayer/a;->x0:Z

    .line 139
    .line 140
    :goto_1
    const v1, 0x7f0a0973

    .line 141
    .line 142
    .line 143
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/e;->findViewById(I)Landroid/view/View;

    .line 144
    .line 145
    .line 146
    move-result-object v1

    .line 147
    check-cast v1, Landroid/widget/TextView;

    .line 148
    .line 149
    iput-object v1, p0, Lcom/mxtech/videoplayer/a;->t0:Landroid/widget/TextView;

    .line 150
    .line 151
    const v1, 0x7f0a068a

    .line 152
    .line 153
    .line 154
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/e;->findViewById(I)Landroid/view/View;

    .line 155
    .line 156
    .line 157
    move-result-object v1

    .line 158
    check-cast v1, Landroid/widget/RelativeLayout;

    .line 159
    .line 160
    iput-object v1, p0, Lcom/mxtech/videoplayer/a;->u0:Landroid/widget/RelativeLayout;

    .line 161
    .line 162
    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    .line 163
    .line 164
    .line 165
    move-result-object v1

    .line 166
    check-cast v1, LlV;

    .line 167
    .line 168
    invoke-virtual {v1, p0}, LlV;->m(Landroid/app/Activity;)Z

    .line 169
    .line 170
    .line 171
    move-result v1

    .line 172
    if-nez v1, :cond_4

    .line 173
    .line 174
    return-void

    .line 175
    :cond_4
    if-nez p1, :cond_5

    .line 176
    .line 177
    invoke-virtual {p0, v0, v2}, Lcom/mxtech/videoplayer/a;->P2(Landroid/content/Intent;Z)V

    .line 178
    .line 179
    .line 180
    :cond_5
    invoke-static {}, Lcom/mxtech/videoplayer/L;->m()LpZ;

    .line 181
    .line 182
    .line 183
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/a;->L2()V

    .line 184
    .line 185
    .line 186
    const p1, 0x7f0a050e

    .line 187
    .line 188
    .line 189
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/e;->findViewById(I)Landroid/view/View;

    .line 190
    .line 191
    .line 192
    move-result-object p1

    .line 193
    check-cast p1, Landroid/view/ViewStub;

    .line 194
    .line 195
    sget-boolean p1, Lcom/mxtech/videoplayer/usb/a;->b:Z

    .line 196
    .line 197
    const-string p1, "usb"

    .line 198
    .line 199
    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 200
    .line 201
    .line 202
    move-result-object p1

    .line 203
    const/4 v0, 0x1

    .line 204
    if-eqz p1, :cond_7

    .line 205
    .line 206
    invoke-static {p0}, LEB0$a;->a(Landroid/content/ContextWrapper;)[LEB0;

    .line 207
    .line 208
    .line 209
    move-result-object p1

    .line 210
    array-length p1, p1

    .line 211
    if-lez p1, :cond_6

    .line 212
    .line 213
    const/4 p1, 0x1

    .line 214
    goto :goto_2

    .line 215
    :cond_6
    const/4 p1, 0x0

    .line 216
    :goto_2
    sput-boolean p1, Lcom/mxtech/videoplayer/usb/a;->b:Z

    .line 217
    .line 218
    :cond_7
    new-instance p1, Lcom/mxtech/videoplayer/usb/a;

    .line 219
    .line 220
    new-instance v1, Lcom/mxtech/videoplayer/a$a;

    .line 221
    .line 222
    invoke-direct {v1, p0}, Lcom/mxtech/videoplayer/a$a;-><init>(Lcom/mxtech/videoplayer/a;)V

    .line 223
    .line 224
    .line 225
    invoke-direct {p1, v1}, Lcom/mxtech/videoplayer/usb/a;-><init>(Lcom/mxtech/videoplayer/usb/a$a;)V

    .line 226
    .line 227
    .line 228
    iput-object p1, p0, Lcom/mxtech/videoplayer/a;->E0:Lcom/mxtech/videoplayer/usb/a;

    .line 229
    .line 230
    new-instance p1, Landroid/content/IntentFilter;

    .line 231
    .line 232
    const-string v1, "com.mxtech.videoplayer.USB_PERMISSION"

    .line 233
    .line 234
    invoke-direct {p1, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 235
    .line 236
    .line 237
    const-string v1, "android.hardware.usb.action.USB_DEVICE_ATTACHED"

    .line 238
    .line 239
    invoke-virtual {p1, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 240
    .line 241
    .line 242
    const-string v1, "android.hardware.usb.action.USB_DEVICE_DETACHED"

    .line 243
    .line 244
    invoke-virtual {p1, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 245
    .line 246
    .line 247
    iget-object v1, p0, Lcom/mxtech/videoplayer/a;->E0:Lcom/mxtech/videoplayer/usb/a;

    .line 248
    .line 249
    invoke-static {p0, v1, p1, v0}, Lsm;->a(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Z)V

    .line 250
    .line 251
    .line 252
    sget-boolean p1, Lcom/mxtech/videoplayer/usb/a;->b:Z

    .line 253
    .line 254
    if-eqz p1, :cond_8

    .line 255
    .line 256
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/a;->Y2()V

    .line 257
    .line 258
    .line 259
    :cond_8
    invoke-static {}, Lm40;->g()Lm40;

    .line 260
    .line 261
    .line 262
    move-result-object p1

    .line 263
    iget-boolean p1, p1, Lm40;->g:Z

    .line 264
    .line 265
    if-nez p1, :cond_9

    .line 266
    .line 267
    invoke-static {}, Lp3;->b()Z

    .line 268
    .line 269
    .line 270
    move-result p1

    .line 271
    if-eqz p1, :cond_9

    .line 272
    .line 273
    new-instance p1, LQv0;

    .line 274
    .line 275
    new-instance v0, LR1;

    .line 276
    .line 277
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 278
    .line 279
    .line 280
    invoke-direct {p1, v0}, LQv0;-><init>(LQv0$a;)V

    .line 281
    .line 282
    .line 283
    invoke-static {}, LqV;->c()Ljava/util/concurrent/ExecutorService;

    .line 284
    .line 285
    .line 286
    move-result-object v0

    .line 287
    new-array v1, v2, [Ljava/lang/Object;

    .line 288
    .line 289
    invoke-virtual {p1, v0, v1}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 290
    .line 291
    .line 292
    :cond_9
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .line 1
    invoke-super {p0, p1}, Lcom/mxtech/videoplayer/ActivityList;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    .line 2
    .line 3
    .line 4
    const v0, 0x7f0a05e7

    .line 5
    .line 6
    .line 7
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    iput-object v0, p0, Lcom/mxtech/videoplayer/a;->v0:Landroid/view/MenuItem;

    .line 12
    .line 13
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/a;->X2()V

    .line 14
    .line 15
    .line 16
    const v0, 0x7f0a0306

    .line 17
    .line 18
    .line 19
    const/4 v1, 0x0

    .line 20
    invoke-static {p1, v0, v1}, Lcom/mxtech/app/Apps;->l(Landroid/view/Menu;IZ)V

    .line 21
    .line 22
    .line 23
    const v0, 0x7f0a05b3

    .line 24
    .line 25
    .line 26
    invoke-static {p1, v0, v1}, Lcom/mxtech/app/Apps;->l(Landroid/view/Menu;IZ)V

    .line 27
    .line 28
    .line 29
    sget-object v0, LlV;->y:LlV;

    .line 30
    .line 31
    invoke-virtual {v0}, LlV;->j()Z

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    const v1, 0x7f0a05b5

    .line 36
    .line 37
    .line 38
    invoke-static {p1, v1, v0}, Lcom/mxtech/app/Apps;->l(Landroid/view/Menu;IZ)V

    .line 39
    .line 40
    .line 41
    sget-object v0, LlV;->y:LlV;

    .line 42
    .line 43
    invoke-virtual {v0}, LlV;->j()Z

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    const v1, 0x7f0a0605

    .line 48
    .line 49
    .line 50
    invoke-static {p1, v1, v0}, Lcom/mxtech/app/Apps;->l(Landroid/view/Menu;IZ)V

    .line 51
    .line 52
    .line 53
    const/4 v0, 0x0

    const v1, 0x7f0a036a

    .line 60
    .line 61
    .line 62
    invoke-static {p1, v1, v0}, Lcom/mxtech/app/Apps;->l(Landroid/view/Menu;IZ)V

    .line 63
    .line 64
    .line 65
    const/4 p1, 0x1

    .line 66
    return p1
.end method

.method public onDestroy()V
    .locals 2

    .line 1
    invoke-super {p0}, Lcom/mxtech/videoplayer/ActivityList;->onDestroy()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->E0:Lcom/mxtech/videoplayer/usb/a;

    .line 5
    .line 6
    invoke-static {p0, v0}, Lsm;->b(LhV;Landroid/content/BroadcastReceiver;)V

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->s0:LPR;

    .line 10
    .line 11
    if-eqz v0, :cond_1

    .line 12
    .line 13
    sget-boolean v1, Lcom/mxtech/app/Apps;->c:Z

    .line 14
    .line 15
    if-eqz v1, :cond_0

    .line 16
    .line 17
    const/4 v1, 0x1

    .line 18
    invoke-virtual {v0, v1}, LPR;->b(Z)V

    .line 19
    .line 20
    .line 21
    invoke-static {}, LSW;->B()V

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    const/4 v1, 0x0

    .line 26
    invoke-virtual {v0, v1}, LPR;->b(Z)V

    .line 27
    .line 28
    .line 29
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->D0:Lw7;

    .line 30
    .line 31
    if-eqz v0, :cond_2

    .line 32
    .line 33
    iget-object v0, v0, Lw7;->d:Ljava/lang/Object;

    .line 34
    .line 35
    check-cast v0, Ljava/lang/ref/WeakReference;

    .line 36
    .line 37
    if-eqz v0, :cond_2

    .line 38
    .line 39
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->clear()V

    .line 40
    .line 41
    .line 42
    :cond_2
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->I0:LGX;

    .line 43
    .line 44
    invoke-virtual {v0}, LGX;->a()V

    .line 45
    .line 46
    .line 47
    return-void
.end method

.method public final onLongClick(Landroid/view/View;)Z
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/a;->K2()Landroid/view/View;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-ne p1, v0, :cond_0

    .line 7
    .line 8
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->w0:Ljava/lang/String;

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    invoke-static {}, LlV;->k()Landroid/content/ContextWrapper;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    iget-object v2, p0, Lcom/mxtech/videoplayer/a;->w0:Ljava/lang/String;

    .line 17
    .line 18
    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    invoke-static {v0, p0, p1}, LVE0;->c(Landroid/widget/Toast;Landroid/app/Activity;Landroid/view/View;)V

    .line 23
    .line 24
    .line 25
    invoke-static {v0}, Lox0;->a(Landroid/widget/Toast;)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 29
    .line 30
    .line 31
    const/4 p1, 0x1

    .line 32
    return p1

    .line 33
    :cond_0
    return v1
.end method

.method public onNewIntent(Landroid/content/Intent;)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Lcom/mxtech/videoplayer/ActivityList;->onNewIntent(Landroid/content/Intent;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    const-string v1, "android.intent.action.SEARCH"

    .line 9
    .line 10
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-eqz v0, :cond_0

    .line 15
    .line 16
    const/4 v0, 0x1

    .line 17
    invoke-virtual {p0, p1, v0}, Lcom/mxtech/videoplayer/a;->P2(Landroid/content/Intent;Z)V

    .line 18
    .line 19
    .line 20
    :cond_0
    return-void
.end method

.method public final onPause()V
    .locals 2

    .line 1
    invoke-super {p0}, LhV;->onPause()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, LTq0;->b()LTq0;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    const/4 v1, 0x1

    .line 9
    iput-boolean v1, v0, LTq0;->t:Z

    .line 10
    .line 11
    return-void
.end method

.method public final onPostResume()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroidx/appcompat/app/e;->onPostResume()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, LTq0;->b()LTq0;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    iget-boolean v1, v0, LTq0;->t:Z

    .line 9
    .line 10
    if-nez v1, :cond_0

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    const/4 v1, 0x0

    .line 14
    iput-boolean v1, v0, LTq0;->t:Z

    .line 15
    .line 16
    :goto_0
    return-void
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .line 1
    invoke-super {p0, p1}, Lcom/mxtech/videoplayer/ActivityList;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    check-cast v0, Lcom/mxtech/videoplayer/e;

    .line 9
    .line 10
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    const-string v0, "check_update"

    .line 14
    .line 15
    const/4 v1, 0x1

    .line 16
    invoke-static {v0, v1}, Lcom/mxtech/videoplayer/f;->a(Ljava/lang/String;Z)Z

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    if-nez v0, :cond_0

    .line 21
    .line 22
    const v0, 0x7f0a036a

    .line 23
    .line 24
    .line 25
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    if-eqz p1, :cond_0

    .line 30
    .line 31
    invoke-interface {p1}, Landroid/view/MenuItem;->getSubMenu()Landroid/view/SubMenu;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    if-eqz p1, :cond_0

    .line 36
    .line 37
    const v0, 0x7f0a01aa

    .line 38
    .line 39
    .line 40
    invoke-interface {p1, v0}, Landroid/view/Menu;->removeItem(I)V

    .line 41
    .line 42
    .line 43
    :cond_0
    return v1
.end method

.method public onStart()V
    .locals 14

    .line 1
    invoke-super {p0}, Lcom/mxtech/videoplayer/ActivityList;->onStart()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Lcom/mxtech/videoplayer/L;->a:Lk8;

    .line 5
    .line 6
    sget-object v0, LlV;->A:LM90;

    .line 7
    .line 8
    iget-object v0, v0, LM90;->d:Landroid/content/SharedPreferences;

    .line 9
    .line 10
    const-string v1, "custom_codec_checksum"

    .line 11
    .line 12
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    const-string v2, "MX.List.Media"

    .line 17
    .line 18
    const/4 v3, 0x0

    .line 19
    if-eqz v0, :cond_3

    .line 20
    .line 21
    sget-object v0, LlV;->A:LM90;

    .line 22
    .line 23
    iget-object v0, v0, LM90;->d:Landroid/content/SharedPreferences;

    .line 24
    .line 25
    const-string v4, "custom_codec"

    .line 26
    .line 27
    const/4 v5, 0x0

    .line 28
    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    if-eqz v0, :cond_3

    .line 33
    .line 34
    new-instance v4, Ljava/io/File;

    .line 35
    .line 36
    invoke-direct {v4, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    .line 40
    .line 41
    .line 42
    move-result v5

    .line 43
    if-eqz v5, :cond_3

    .line 44
    .line 45
    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    .line 46
    .line 47
    .line 48
    move-result-wide v5

    .line 49
    sget-object v7, LlV;->A:LM90;

    .line 50
    .line 51
    iget-object v7, v7, LM90;->d:Landroid/content/SharedPreferences;

    .line 52
    .line 53
    const-string v8, "custom_codec.date.libffmpeg"

    .line 54
    .line 55
    const-wide/16 v9, 0x0

    .line 56
    .line 57
    invoke-interface {v7, v8, v9, v10}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    .line 58
    .line 59
    .line 60
    move-result-wide v11

    .line 61
    const-string v7, "custom_codec.size.libffmpeg"

    .line 62
    .line 63
    cmp-long v13, v5, v11

    .line 64
    .line 65
    if-nez v13, :cond_0

    .line 66
    .line 67
    invoke-virtual {v4}, Ljava/io/File;->length()J

    .line 68
    .line 69
    .line 70
    move-result-wide v5

    .line 71
    sget-object v11, LlV;->A:LM90;

    .line 72
    .line 73
    iget-object v11, v11, LM90;->d:Landroid/content/SharedPreferences;

    .line 74
    .line 75
    invoke-interface {v11, v7, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 76
    .line 77
    .line 78
    move-result v11

    .line 79
    int-to-long v11, v11

    .line 80
    cmp-long v13, v5, v11

    .line 81
    .line 82
    if-eqz v13, :cond_3

    .line 83
    .line 84
    :cond_0
    :try_start_0
    invoke-virtual {v4}, Ljava/io/File;->length()J

    .line 85
    .line 86
    .line 87
    move-result-wide v5

    .line 88
    sget-object v11, LlV;->A:LM90;

    .line 89
    .line 90
    iget-object v11, v11, LM90;->d:Landroid/content/SharedPreferences;

    .line 91
    .line 92
    invoke-interface {v11, v7, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 93
    .line 94
    .line 95
    move-result v7

    .line 96
    int-to-long v11, v7

    .line 97
    cmp-long v7, v5, v11

    .line 98
    .line 99
    if-nez v7, :cond_2

    .line 100
    .line 101
    invoke-static {v0}, Lcom/mxtech/videoplayer/L;->i(Ljava/lang/String;)J

    .line 102
    .line 103
    .line 104
    move-result-wide v5

    .line 105
    sget-object v0, LlV;->A:LM90;

    .line 106
    .line 107
    iget-object v0, v0, LM90;->d:Landroid/content/SharedPreferences;

    .line 108
    .line 109
    invoke-interface {v0, v1, v9, v10}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    .line 110
    .line 111
    .line 112
    move-result-wide v9

    .line 113
    cmp-long v0, v5, v9

    .line 114
    .line 115
    if-eqz v0, :cond_1

    .line 116
    .line 117
    goto :goto_0

    .line 118
    :cond_1
    sget-object v0, LlV;->A:LM90;

    .line 119
    .line 120
    iget-object v0, v0, LM90;->d:Landroid/content/SharedPreferences;

    .line 121
    .line 122
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 123
    .line 124
    .line 125
    move-result-object v0

    .line 126
    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    .line 127
    .line 128
    .line 129
    move-result-wide v4

    .line 130
    invoke-interface {v0, v8, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 131
    .line 132
    .line 133
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 134
    .line 135
    .line 136
    goto :goto_1

    .line 137
    :cond_2
    :goto_0
    sget-object v0, LlV;->A:LM90;

    .line 138
    .line 139
    iget-object v0, v0, LM90;->d:Landroid/content/SharedPreferences;

    .line 140
    .line 141
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 142
    .line 143
    .line 144
    move-result-object v0

    .line 145
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 146
    .line 147
    .line 148
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 149
    .line 150
    .line 151
    const v0, 0x7f12067e

    .line 152
    .line 153
    .line 154
    invoke-static {p0, v0}, Lcom/mxtech/videoplayer/L;->v(Landroid/app/Activity;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 155
    .line 156
    .line 157
    goto :goto_1

    .line 158
    :catch_0
    const-string v0, "Cannot get checksum from custom codec path."

    .line 159
    .line 160
    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    .line 162
    .line 163
    :cond_3
    :goto_1
    new-instance v0, LLo;

    .line 164
    .line 165
    invoke-direct {v0, p0}, LLo;-><init>(Lcom/mxtech/videoplayer/d;)V

    .line 166
    .line 167
    .line 168
    invoke-virtual {v0}, LLo;->c()V

    .line 169
    .line 170
    .line 171
    sget-boolean v0, LV90;->k0:Z

    .line 172
    .line 173
    if-eqz v0, :cond_4

    .line 174
    .line 175
    invoke-static {}, Lcom/mxtech/videoplayer/k;->a()Lcom/mxtech/videoplayer/k;

    .line 176
    .line 177
    .line 178
    move-result-object v0

    .line 179
    const/16 v1, -0x64

    .line 180
    .line 181
    invoke-virtual {v0, p0, v2, v1}, Lcom/mxtech/videoplayer/k;->b(Lcom/mxtech/videoplayer/k$c;Ljava/lang/String;I)Landroid/support/v4/media/session/MediaSessionCompat;

    .line 182
    .line 183
    .line 184
    :cond_4
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->y0:LYx0;

    .line 185
    .line 186
    const-string v1, "List"

    .line 187
    .line 188
    invoke-static {v0, v1}, LhE;->a(LYx0;Ljava/lang/String;)V

    .line 189
    .line 190
    .line 191
    sget-object v0, Lay0;->c:Lay0$b;

    .line 192
    .line 193
    new-instance v1, LBl;

    .line 194
    .line 195
    const/16 v2, 0xa

    .line 196
    .line 197
    invoke-direct {v1, v2}, LBl;-><init>(I)V

    .line 198
    .line 199
    .line 200
    const-string v2, "mxList"

    .line 201
    .line 202
    invoke-static {v2, v0, v1}, Lfy0;->f(Ljava/lang/String;Ley0;Lta0;)V

    .line 203
    .line 204
    .line 205
    invoke-static {}, Lp3;->b()Z

    .line 206
    .line 207
    .line 208
    move-result v0

    .line 209
    if-eqz v0, :cond_6

    .line 210
    .line 211
    invoke-virtual {p0}, Landroidx/fragment/app/m;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    .line 212
    .line 213
    .line 214
    move-result-object v0

    .line 215
    invoke-static {v0}, LLV;->O1(Landroidx/fragment/app/FragmentManager;)Z

    .line 216
    .line 217
    .line 218
    invoke-virtual {p0}, Landroidx/fragment/app/m;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    .line 219
    .line 220
    .line 221
    move-result-object v0

    .line 222
    if-eqz v0, :cond_5

    .line 223
    .line 224
    const-string v1, "ManageAllFilePermissionDialogMini"

    .line 225
    .line 226
    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->D(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    .line 227
    .line 228
    .line 229
    move-result-object v0

    .line 230
    instance-of v1, v0, LMV;

    .line 231
    .line 232
    if-eqz v1, :cond_5

    .line 233
    .line 234
    check-cast v0, LMV;

    .line 235
    .line 236
    invoke-virtual {v0}, LMV;->O1()V

    .line 237
    .line 238
    .line 239
    :cond_5
    const/4 v0, 0x1

    .line 240
    invoke-virtual {p0, v0}, Lcom/mxtech/videoplayer/a;->S2(Z)V

    .line 241
    .line 242
    .line 243
    goto :goto_2

    .line 244
    :cond_6
    invoke-virtual {p0, v3}, Lcom/mxtech/videoplayer/a;->S2(Z)V

    .line 245
    .line 246
    .line 247
    :goto_2
    return-void
.end method

.method public final onStop()V
    .locals 2

    .line 1
    invoke-super {p0}, Lzx0;->onStop()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Lcom/mxtech/videoplayer/k;->a()Lcom/mxtech/videoplayer/k;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    invoke-static {p0}, Lcom/mxtech/videoplayer/k;->c(Lcom/mxtech/videoplayer/k$c;)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0}, Lcom/mxtech/videoplayer/k;->d()V

    .line 15
    .line 16
    .line 17
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->r0:Landroid/os/Handler;

    .line 18
    .line 19
    const/16 v1, 0x64

    .line 20
    .line 21
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 22
    .line 23
    .line 24
    iget-object v0, p0, Lcom/mxtech/videoplayer/a;->G0:Lcom/mxtech/videoplayer/a$f;

    .line 25
    .line 26
    if-eqz v0, :cond_0

    .line 27
    .line 28
    iget-object v0, v0, Lcom/mxtech/videoplayer/a$f;->d:Lcom/mxtech/media/MediaScanner;

    .line 29
    .line 30
    invoke-virtual {v0}, Lcom/mxtech/media/MediaScanner;->h()V

    .line 31
    .line 32
    .line 33
    :cond_0
    return-void
.end method

.method public final onSupportActionModeFinished(Lv1;)V
    .locals 0

    .line 1
    invoke-super {p0, p1}, Lcom/mxtech/videoplayer/ActivityList;->onSupportActionModeFinished(Lv1;)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Lcom/mxtech/videoplayer/ActivityList;->f0:Landroidx/fragment/app/FragmentManager;

    .line 5
    .line 6
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->F()I

    .line 7
    .line 8
    .line 9
    move-result p1

    .line 10
    if-gtz p1, :cond_0

    .line 11
    .line 12
    sget-object p1, LlV;->y:LlV;

    .line 13
    .line 14
    invoke-virtual {p1}, LlV;->j()Z

    .line 15
    .line 16
    .line 17
    move-result p1

    .line 18
    if-nez p1, :cond_0

    .line 19
    .line 20
    const/4 p1, 0x1

    .line 21
    goto :goto_0

    .line 22
    :cond_0
    const/4 p1, 0x0

    .line 23
    :goto_0
    invoke-virtual {p0, p1}, Lcom/mxtech/videoplayer/a;->S2(Z)V

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method public final onSupportActionModeStarted(Lv1;)V
    .locals 0

    .line 1
    invoke-super {p0, p1}, Lcom/mxtech/videoplayer/ActivityList;->onSupportActionModeStarted(Lv1;)V

    .line 2
    .line 3
    .line 4
    const/4 p1, 0x0

    .line 5
    invoke-virtual {p0, p1}, Lcom/mxtech/videoplayer/a;->S2(Z)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public final onUserInteraction()V
    .locals 1

    .line 1
    invoke-super {p0}, Landroid/app/Activity;->onUserInteraction()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/ActivityList;->B2()Landroidx/fragment/app/Fragment;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    check-cast v0, Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    invoke-virtual {v0}, Lcom/mxtech/videoplayer/list/MediaListFragment;->t2()V

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0}, Lcom/mxtech/videoplayer/list/MediaListFragment;->u2()V

    .line 16
    .line 17
    .line 18
    :cond_0
    return-void
.end method

.method public final synthetic q(J)V
    .locals 0

    .line 1
    return-void
.end method

.method public final q0()Lcom/m/x/player/pandora/common/fromstack/FromStack;
    .locals 0

    const/4 p0, 0x0

    throw p0
.end method

.method public final q2(Z)V
    .locals 4

    .line 1
    if-eqz p1, :cond_1

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    if-eqz p1, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    sget-object p1, LlV;->A:LM90;

    .line 11
    .line 12
    iget-object p1, p1, LM90;->d:Landroid/content/SharedPreferences;

    .line 13
    .line 14
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    invoke-static {}, Lcom/mxtech/videoplayer/L;->l()Landroid/content/pm/PackageInfo;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    iget v0, v0, Landroid/content/pm/PackageInfo;->versionCode:I

    .line 23
    .line 24
    int-to-long v0, v0

    .line 25
    const-wide/16 v2, 0x2710

    .line 26
    .line 27
    rem-long/2addr v0, v2

    .line 28
    long-to-int v1, v0

    .line 29
    const-string v0, "noticed_version"

    .line 30
    .line 31
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 32
    .line 33
    .line 34
    const-string v0, "termsAndPrivacy_180524"

    .line 35
    .line 36
    const/4 v1, 0x1

    .line 37
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 38
    .line 39
    .line 40
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 41
    .line 42
    .line 43
    :cond_1
    :goto_0
    return-void
.end method

.method public final setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V
    .locals 0

    .line 1
    invoke-super {p0, p1}, Lzx0;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lcom/mxtech/videoplayer/a;->H2()V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public final synthetic t1()V
    .locals 0

    .line 1
    return-void
.end method

.method public final z(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    const/4 v0, -0x1

    .line 5
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    sparse-switch v1, :sswitch_data_0

    .line 10
    .line 11
    .line 12
    goto/16 :goto_0

    .line 13
    .line 14
    :sswitch_0
    const-string v1, "com.mxtech.playlist.view.BackToTopView"

    .line 15
    .line 16
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    if-nez v1, :cond_0

    .line 21
    .line 22
    goto/16 :goto_0

    .line 23
    .line 24
    :cond_0
    const/16 v0, 0xf

    .line 25
    .line 26
    goto/16 :goto_0

    .line 27
    .line 28
    :sswitch_1
    const-string v1, "com.mxtech.videoplayer.fastscroll.FastScroller"

    .line 29
    .line 30
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    move-result v1

    .line 34
    if-nez v1, :cond_1

    .line 35
    .line 36
    goto/16 :goto_0

    .line 37
    .line 38
    :cond_1
    const/16 v0, 0xe

    .line 39
    .line 40
    goto/16 :goto_0

    .line 41
    .line 42
    :sswitch_2
    const-string v1, "com.google.android.material.internal.NavigationMenuView"

    .line 43
    .line 44
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    move-result v1

    .line 48
    if-nez v1, :cond_2

    .line 49
    .line 50
    goto/16 :goto_0

    .line 51
    .line 52
    :cond_2
    const/16 v0, 0xd

    .line 53
    .line 54
    goto/16 :goto_0

    .line 55
    .line 56
    :sswitch_3
    const-string v1, "com.mxtech.videoplayer.optionsmenu.view.OptionsMenuSelectTextView"

    .line 57
    .line 58
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 59
    .line 60
    .line 61
    move-result v1

    .line 62
    if-nez v1, :cond_3

    .line 63
    .line 64
    goto/16 :goto_0

    .line 65
    .line 66
    :cond_3
    const/16 v0, 0xc

    .line 67
    .line 68
    goto/16 :goto_0

    .line 69
    .line 70
    :sswitch_4
    const-string v1, "com.mxtech.widget.shimmer.ShimmerLayout"

    .line 71
    .line 72
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 73
    .line 74
    .line 75
    move-result v1

    .line 76
    if-nez v1, :cond_4

    .line 77
    .line 78
    goto/16 :goto_0

    .line 79
    .line 80
    :cond_4
    const/16 v0, 0xb

    .line 81
    .line 82
    goto/16 :goto_0

    .line 83
    .line 84
    :sswitch_5
    const-string v1, "com.mxtech.cast.core.CastMediaRouteButton"

    .line 85
    .line 86
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 87
    .line 88
    .line 89
    move-result v1

    .line 90
    if-nez v1, :cond_5

    .line 91
    .line 92
    goto/16 :goto_0

    .line 93
    .line 94
    :cond_5
    const/16 v0, 0xa

    .line 95
    .line 96
    goto/16 :goto_0

    .line 97
    .line 98
    :sswitch_6
    const-string v1, "com.mxtech.videoplayer.widget.bubble.BubbleLayout"

    .line 99
    .line 100
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 101
    .line 102
    .line 103
    move-result v1

    .line 104
    if-nez v1, :cond_6

    .line 105
    .line 106
    goto/16 :goto_0

    .line 107
    .line 108
    :cond_6
    const/16 v0, 0x9

    .line 109
    .line 110
    goto/16 :goto_0

    .line 111
    .line 112
    :sswitch_7
    const-string v1, "com.mxtech.videoplayer.widget.CheckableConstraintLayout"

    .line 113
    .line 114
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 115
    .line 116
    .line 117
    move-result v1

    .line 118
    if-nez v1, :cond_7

    .line 119
    .line 120
    goto/16 :goto_0

    .line 121
    .line 122
    :cond_7
    const/16 v0, 0x8

    .line 123
    .line 124
    goto/16 :goto_0

    .line 125
    .line 126
    :sswitch_8
    const-string v1, "androidx.recyclerview.widget.RecyclerView"

    .line 127
    .line 128
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 129
    .line 130
    .line 131
    move-result v1

    .line 132
    if-nez v1, :cond_8

    .line 133
    .line 134
    goto :goto_0

    .line 135
    :cond_8
    const/4 v0, 0x7

    .line 136
    goto :goto_0

    .line 137
    :sswitch_9
    const-string v1, "com.mxtech.widget.VpSwipeRefreshLayout"

    .line 138
    .line 139
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 140
    .line 141
    .line 142
    move-result v1

    .line 143
    if-nez v1, :cond_9

    .line 144
    .line 145
    goto :goto_0

    .line 146
    :cond_9
    const/4 v0, 0x6

    .line 147
    goto :goto_0

    .line 148
    :sswitch_a
    const-string v1, "com.mxtech.videoplayer.list.MoveDialogLayout"

    .line 149
    .line 150
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 151
    .line 152
    .line 153
    move-result v1

    .line 154
    if-nez v1, :cond_a

    .line 155
    .line 156
    goto :goto_0

    .line 157
    :cond_a
    const/4 v0, 0x5

    .line 158
    goto :goto_0

    .line 159
    :sswitch_b
    const-string v1, "com.google.android.material.appbar.AppBarLayout"

    .line 160
    .line 161
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 162
    .line 163
    .line 164
    move-result v1

    .line 165
    if-nez v1, :cond_b

    .line 166
    .line 167
    goto :goto_0

    .line 168
    :cond_b
    const/4 v0, 0x4

    .line 169
    goto :goto_0

    .line 170
    :sswitch_c
    const-string v1, "com.mxtech.videoplayer.list.MediaListItemLayout"

    .line 171
    .line 172
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 173
    .line 174
    .line 175
    move-result v1

    .line 176
    if-nez v1, :cond_c

    .line 177
    .line 178
    goto :goto_0

    .line 179
    :cond_c
    const/4 v0, 0x3

    .line 180
    goto :goto_0

    .line 181
    :sswitch_d
    const-string v1, "com.mxtech.videoplayer.ActivityList$SwipeRefresher"

    .line 182
    .line 183
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 184
    .line 185
    .line 186
    move-result v1

    .line 187
    if-nez v1, :cond_d

    .line 188
    .line 189
    goto :goto_0

    .line 190
    :cond_d
    const/4 v0, 0x2

    .line 191
    goto :goto_0

    .line 192
    :sswitch_e
    const-string v1, "android.widget.Space"

    .line 193
    .line 194
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 195
    .line 196
    .line 197
    move-result v1

    .line 198
    if-nez v1, :cond_e

    .line 199
    .line 200
    goto :goto_0

    .line 201
    :cond_e
    const/4 v0, 0x1

    .line 202
    goto :goto_0

    .line 203
    :sswitch_f
    const-string v1, "com.google.android.flexbox.FlexboxLayout"

    .line 204
    .line 205
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 206
    .line 207
    .line 208
    move-result v1

    .line 209
    if-nez v1, :cond_f

    .line 210
    .line 211
    goto :goto_0

    .line 212
    :cond_f
    const/4 v0, 0x0

    .line 213
    :goto_0
    packed-switch v0, :pswitch_data_0

    .line 214
    .line 215
    .line 216
    const/4 v0, 0x0

    .line 217
    goto/16 :goto_1

    .line 218
    .line 219
    :pswitch_0
    new-instance v0, Lcom/mxtech/videoplaylist/view/BackToTopView;

    .line 220
    .line 221
    invoke-direct {v0, p2, p3}, Lcom/mxtech/videoplaylist/view/BackToTopView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 222
    .line 223
    .line 224
    goto :goto_1

    .line 225
    :pswitch_1
    new-instance v0, Lcom/mxtech/videoplayer/fastscroll/FastScroller;

    .line 226
    .line 227
    invoke-direct {v0, p2, p3}, Lcom/mxtech/videoplayer/fastscroll/FastScroller;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 228
    .line 229
    .line 230
    goto :goto_1

    .line 231
    :pswitch_2
    new-instance v0, Lcom/google/android/material/internal/NavigationMenuView;

    .line 232
    .line 233
    invoke-direct {v0, p2, p3}, Lcom/google/android/material/internal/NavigationMenuView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 234
    .line 235
    .line 236
    goto :goto_1

    .line 237
    :pswitch_3
    new-instance v0, Lcom/mxtech/videoplayer/optionsmenu/view/OptionsMenuSelectTextView;

    .line 238
    .line 239
    invoke-direct {v0, p2, p3}, Lcom/mxtech/videoplayer/optionsmenu/view/OptionsMenuSelectTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 240
    .line 241
    .line 242
    goto :goto_1

    .line 243
    :pswitch_4
    new-instance v0, Lcom/mxtech/widget/shimmer/ShimmerLayout;

    .line 244
    .line 245
    invoke-direct {v0, p2, p3}, Lcom/mxtech/widget/shimmer/ShimmerLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 246
    .line 247
    .line 248
    goto :goto_1

    .line 249
    :pswitch_5
    new-instance v0, Lcom/mxtech/cast/core/CastMediaRouteButton;

    .line 250
    .line 251
    invoke-direct {v0, p2, p3}, Lcom/mxtech/cast/core/CastMediaRouteButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 252
    .line 253
    .line 254
    goto :goto_1

    .line 255
    :pswitch_6
    new-instance v0, Lcom/mxtech/videoplayer/widget/bubble/BubbleLayout;

    .line 256
    .line 257
    invoke-direct {v0, p2, p3}, Lcom/mxtech/videoplayer/widget/bubble/BubbleLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 258
    .line 259
    .line 260
    goto :goto_1

    .line 261
    :pswitch_7
    new-instance v0, Lcom/mxtech/videoplayer/widget/CheckableConstraintLayout;

    .line 262
    .line 263
    invoke-direct {v0, p2, p3}, Lcom/mxtech/videoplayer/widget/CheckableConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 264
    .line 265
    .line 266
    goto :goto_1

    .line 267
    :pswitch_8
    new-instance v0, Landroidx/recyclerview/widget/RecyclerView;

    .line 268
    .line 269
    invoke-direct {v0, p2, p3}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 270
    .line 271
    .line 272
    goto :goto_1

    .line 273
    :pswitch_9
    new-instance v0, Lcom/mxtech/widget/VpSwipeRefreshLayout;

    .line 274
    .line 275
    invoke-direct {v0, p2, p3}, Lcom/mxtech/widget/VpSwipeRefreshLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 276
    .line 277
    .line 278
    goto :goto_1

    .line 279
    :pswitch_a
    new-instance v0, Lcom/mxtech/videoplayer/list/MoveDialogLayout;

    .line 280
    .line 281
    invoke-direct {v0, p2, p3}, Lcom/mxtech/videoplayer/list/MoveDialogLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 282
    .line 283
    .line 284
    goto :goto_1

    .line 285
    :pswitch_b
    new-instance v0, Lcom/google/android/material/appbar/AppBarLayout;

    .line 286
    .line 287
    invoke-direct {v0, p2, p3}, Lcom/google/android/material/appbar/AppBarLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 288
    .line 289
    .line 290
    goto :goto_1

    .line 291
    :pswitch_c
    new-instance v0, Lcom/mxtech/videoplayer/list/MediaListItemLayout;

    .line 292
    .line 293
    invoke-direct {v0, p2, p3}, Lcom/mxtech/videoplayer/list/MediaListItemLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 294
    .line 295
    .line 296
    goto :goto_1

    .line 297
    :pswitch_d
    new-instance v0, Lcom/mxtech/videoplayer/ActivityList$SwipeRefresher;

    .line 298
    .line 299
    invoke-direct {v0, p2, p3}, Lcom/mxtech/videoplayer/ActivityList$SwipeRefresher;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 300
    .line 301
    .line 302
    goto :goto_1

    .line 303
    :pswitch_e
    new-instance v0, Landroid/widget/Space;

    .line 304
    .line 305
    invoke-direct {v0, p2, p3}, Landroid/widget/Space;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 306
    .line 307
    .line 308
    goto :goto_1

    .line 309
    :pswitch_f
    new-instance v0, Lcom/google/android/flexbox/FlexboxLayout;

    .line 310
    .line 311
    invoke-direct {v0, p2, p3}, Lcom/google/android/flexbox/FlexboxLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 312
    .line 313
    .line 314
    :goto_1
    if-eqz v0, :cond_10

    .line 315
    .line 316
    return-object v0

    .line 317
    :cond_10
    invoke-super {p0, p1, p2, p3}, LiV;->z(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    .line 318
    .line 319
    .line 320
    move-result-object p1

    .line 321
    return-object p1

    .line 322
    nop

    .line 323
    :sswitch_data_0
    .sparse-switch
        -0x6eb633c7 -> :sswitch_f
        -0x67625a25 -> :sswitch_e
        -0x3d95e20d -> :sswitch_d
        -0x32dd0c5f -> :sswitch_c
        -0x1fc92048 -> :sswitch_b
        0x66b5501 -> :sswitch_a
        0x7ff988f -> :sswitch_9
        0x872aae9 -> :sswitch_8
        0xa429151 -> :sswitch_7
        0x19f1aea0 -> :sswitch_6
        0x2c5b40f6 -> :sswitch_5
        0x39ba5f34 -> :sswitch_4
        0x5704d225 -> :sswitch_3
        0x582fab49 -> :sswitch_2
        0x618bc989 -> :sswitch_1
        0x7942854b -> :sswitch_0
    .end sparse-switch

    .line 324
    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    .line 331
    .line 332
    .line 333
    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    .line 339
    .line 340
    .line 341
    .line 342
    .line 343
    .line 344
    .line 345
    .line 346
    .line 347
    .line 348
    .line 349
    .line 350
    .line 351
    .line 352
    .line 353
    .line 354
    .line 355
    .line 356
    .line 357
    .line 358
    .line 359
    .line 360
    .line 361
    .line 362
    .line 363
    .line 364
    .line 365
    .line 366
    .line 367
    .line 368
    .line 369
    .line 370
    .line 371
    .line 372
    .line 373
    .line 374
    .line 375
    .line 376
    .line 377
    .line 378
    .line 379
    .line 380
    .line 381
    .line 382
    .line 383
    .line 384
    .line 385
    .line 386
    .line 387
    .line 388
    .line 389
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final synthetic z0()V
    .locals 0

    .line 1
    return-void
.end method

.method public z2()I
    .locals 1

    .line 1
    sget-object v0, LlV;->y:LlV;

    .line 2
    .line 3
    invoke-virtual {v0}, LlV;->j()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    goto :goto_0

    .line 11
    :cond_0
    const/4 v0, 0x4

    .line 12
    :goto_0
    return v0
.end method
