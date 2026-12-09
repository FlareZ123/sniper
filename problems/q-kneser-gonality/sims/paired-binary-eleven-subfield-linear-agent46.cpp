#define main block_original_main
#include "paired-binary-eleven-all-block-agent46.cpp"
#undef main
// D(w) and B(w) are L-linear, where L=GF(8); E,C arbitrary binary-linear.
int D[64],B[64],Xidx[64],dw[64],dw2[64],thetaNorm[64],P[32][32][64],shift1[32][64],shift0[64];
U allowed[32][32];
int onecases=0,allcases=0;long long num=0,noncancel=0;long long hn[6]={};
int cval[32],evals[32],order[5];
int saveall=1;
struct M{array<uint16_t,11> a;};
vector<M> good,outs;
M Rmat[64],Nzero;
int rank11(M a){int r=0;uint16_t basis[11]={};for(int c:a.a){while(c){int j=31-__builtin_clz(c);if(basis[j])c^=basis[j];else{basis[j]=c;r++;break;}}}return r;}
M matplus(M a,M b){for(int i=0;i<11;i++)a.a[i]^=b.a[i];return a;}
bool offdiag(M a){for(int j=0;j<5;j++)if(a.a[j]>>5)return true;for(int j=5;j<11;j++)if(a.a[j]&31)return true;return false;}
bool normlow(M a){int b=a.a[5]>>5;for(int j=0;j<6;j++){int t=1;for(int i=0;i<8;i++)t=km[t][1<<j];if((a.a[j+5]>>5)!=km[b][t])return false;}return true;}
void mkR(){for(int a=0;a<64;a++){for(int j=0;j<5;j++)Rmat[a].a[j]=km[a][xb[j]]<<5;for(int j=0;j<6;j++){int w=1<<j,z=km[a][w];Rmat[a].a[j+5]=Xidx[z^tr[lm[rho][z&7]]]|(km[km[a][a]][w]<<5);}}for(int j=0;j<5;j++)Nzero.a[j]=1<<j;for(int j=0;j<6;j++){int t=1;for(int i=0;i<8;i++)t=km[t][1<<j];Nzero.a[j+5]=km[8][t]<<5;}}
bool onlyR(M a){int y[32]={};for(int x=1;x<32;x++){y[x]=y[x&(x-1)]^(a.a[__builtin_ctz(x)]&31);if(!y[x])return false;}for(auto r:Rmat){if(rank11(matplus(a,r))<11)return false;}return true;}
bool compatible(M a){int y[32]={};for(int x=1;x<32;x++){y[x]=y[x&(x-1)]^(a.a[__builtin_ctz(x)]&31);if(!y[x]||y[x]==x)return false;}for(auto r:Rmat){M z=matplus(a,r);if(rank11(z)<11||rank11(matplus(z,Nzero))<11)return false;}return true;}
void prep(){for(int i=0;i<32;i++)Xidx[xv[i]]=i;for(int w=1;w<64;w++){shift0[w]=km[8][km[inv[w]][normv[w]]];thetaNorm[w]=normv[w]<<3;for(int x=0;x<32;x++){shift1[x][w]=km[xv[x]^1][inv[w]];for(int y=0;y<32;y++)P[x][y][w]=km[km[xv[y]][xv[y]^xv[x]]][inv[w]];}}}
U goodE(int x,int y){if(y==0||x==y)return 0;U f=0;int x0=xv[x];for(int w=1;w<64;w++){int a=P[x][y][w]^dw2[w]^km[dw[w]][x0]^B[w];int b=a^shift1[x][w],c=a^shift0[w],d=b^shift0[w];f|=(1ULL<<a)|(1ULL<<b)|(1ULL<<c)|(1ULL<<d);if(f==~0ULL)return 0;}return ~f;}
void highdfs2(int r){hn[r]++;if(r==5){num++;bool cancel=true;for(int w=1;w<64;w++){if((km[D[w]][D[w]]^km[w][B[w]])&7){cancel=false;break;}for(int x=1;x<32;x++)if((km[D[w]][xv[x]]^km[w][evals[x]])&7){cancel=false;break;}if(!cancel)break;}noncancel+=!cancel;if(!cancel||saveall){M a{};for(int j=0;j<5;j++)a.a[j]=cval[1<<j]|(evals[1<<j]<<5);for(int j=0;j<6;j++)a.a[j+5]=Xidx[D[1<<j]]|(B[1<<j]<<5);good.push_back(a);if(!cancel){assert(!offdiag(a)&&normlow(a));outs.push_back(a);}}return;}int x=order[r];for(int y=1;y<32;y++){U es=allowed[x][y];while(es){int e=__builtin_ctzll(es);es&=es-1;bool ok=true;for(int i=0;i<(1<<r);i++){int z=0;for(int j=0;j<r;j++)if(i>>j&1)z^=order[j];int a=z^x,cy=cval[z]^y,ee=evals[z]^e;if(!(allowed[a][cy]>>ee&1)){ok=false;break;}cval[a]=cy;evals[a]=ee;}if(ok)highdfs2(r+1);}}}
int main(int argc,char**argv){if(argc>1)delta=atoi(argv[1]);if(argc>2)rho=atoi(argv[2]);if(argc>3)saveall=atoi(argv[3]);setup();prep();mkR();int x0=Xidx[8];assert(x0);int valid0=0;for(int al=0;al<8;al++)for(int be=0;be<8;be++){for(int w=1;w<64;w++){D[w]=(lm[al][w&7]^lm[be][w>>3])<<3;dw[w]=km[D[w]][inv[w]];dw2[w]=km[km[D[w]][D[w]]][inv[w]];}for(int b0=0;b0<64;b0++)for(int b1=0;b1<64;b1++){bool ok=true;for(int w=1;w<=15;w++){if(w!=1&&w<8)continue;int z=km[b0][w&7]^km[b1][w>>3];int h=km[D[w]][D[w]]^km[w][z];if(!(h>>3)||!((h^thetaNorm[w])>>3)){ok=false;break;}}if(!ok)continue;valid0++;for(int w=1;w<64;w++)B[w]=km[b0][w&7]^km[b1][w>>3];int ct=0;for(int y=1;y<32;y++){allowed[x0][y]=goodE(x0,y);ct+=__builtin_popcountll(allowed[x0][y]);}if(!ct)continue;onecases++;vector<pair<int,int>> counts{{ct,x0}};for(int x=1;x<32;x++)if(x!=x0){int ct=0;for(int y=1;y<32;y++){allowed[x][y]=goodE(x,y);ct+=__builtin_popcountll(allowed[x][y]);}if(!ct){ok=false;break;}counts.push_back({ct,x});}if(!ok)continue;allcases++;sort(counts.begin(),counts.end());U span=1;int nd=0;for(auto [cnt,x]:counts)if(!(span>>x&1)){order[nd++]=x;span|=shifts(span,x);}assert(nd==5);highdfs2(0);}}
const int expect[4][4]={{80652,26884,26884,26884},{80648,26892,26892,26880},{80648,26880,26892,26892},{80648,26892,26880,26892}};
const int exout[4][4]={{12,4,4,4},{8,12,12,0},{8,0,12,12},{8,12,0,12}};
const int excoeff[4][4]={{1,1,1,1},{5,3,3,0},{7,0,5,5},{3,7,0,7}};
assert(valid0==30720&&onecases==30720&&allcases==30720);assert(num==expect[delta/2][rho/2]&&noncancel==exout[delta/2][rho/2]);
set<int> coeff;for(auto a:outs){assert(compatible(a));coeff.insert((a.a[5]>>5)&7);}assert(coeff.size()<=1);assert((coeff.empty()?0:*coeff.begin())==excoeff[delta/2][rho/2]);
long long pairct=0,singlect=0;if(saveall){for(auto a:outs)for(auto b:good){M diff=matplus(a,b);if(compatible(diff))pairct++;if(onlyR(diff)){assert(diff.a==Nzero.a);singlect++;}}assert(pairct==0&&singlect==noncancel);}
cout<<"delta="<<delta<<" rho="<<rho<<" valid0="<<valid0<<" total="<<num<<" exceptions="<<noncancel<<" paired_cross="<<pairct<<" PASS\n";
}
