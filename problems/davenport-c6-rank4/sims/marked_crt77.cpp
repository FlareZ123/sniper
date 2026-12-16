// Exact residual search for the marked (2,2,2) high profile.
// High odd labels independent; normalize to e1,e2,e3. A fourth active
// label is e4. Enumerate the remaining six active labels by CRT covers.
#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <string>
#include <map>
#include <set>
#include <immintrin.h>
using namespace std;
using Mask=array<uint64_t,64>;using Vec=array<int,4>;using State=array<int,3>;using P=array<unsigned char,625>;
const int N=625;int pw[]={1,5,25,125,625,3125,15625};
array<unsigned char,6> digits[15625],counts[4096];unsigned char dotv[15625][4096],support[4096];Mask baseSafe[15625][2],bp[3][2],allowed[3][15625];
int a4[N][4],ad[N][N],neg[N],mul[5][N],proj[N];
vector<vector<int>>classes;vector<int>good;vector<vector<array<int,12>>>profiles;
int m[12],num[12],req[4096],weight[4096],mark=0;int id0;
int moncap[10][625],nmon[10];const int CAP[4]={2,2,2,3};const int TOP=2+2*5+2*25+3*125;
long long tested=0,covers=0,top_pass=0,terminal=0,stages[6]{},linear_reject[6]{},domain_reject[6]{};
int mod(int x){x%=5;return x<0?x+5:x;}int xorcode(int mask){int b=0;for(int i=0;i<12;i++)if(mask>>i&1)b^=i+4;return b;}
void init(){
 for(int x=0;x<15625;x++){int z=x;for(int j=0;j<6;j++){digits[x][j]=z%5;z/=5;}}
 for(int r=0;r<4096;r++)for(int j=0;j<6;j++){counts[r][j]=(r>>(2*j))&3;if(counts[r][j])support[r]|=1<<j;}
 for(int x=0;x<15625;x++)for(int r=0;r<4096;r++){int z=0;for(int j=0;j<6;j++)z+=digits[x][j]*counts[r][j];dotv[x][r]=z%5;if(z%5==2||z%5==4)baseSafe[x][0][r>>6]|=1ull<<(r&63);if(z%5==1||z%5==3)baseSafe[x][1][r>>6]|=1ull<<(r&63);}
 for(int x=0;x<N;x++){int z=x,d=0;bool fits=true;for(int j=0;j<4;j++){a4[x][j]=z%5;z/=5;d+=a4[x][j];if(a4[x][j]>CAP[j])fits=false;}if(fits)moncap[d][nmon[d]++]=x;}
 for(int x=0;x<N;x++)for(int r=0;r<5;r++){int z=0;for(int j=0;j<4;j++)z+=mod(r*a4[x][j])*pw[j];mul[r][x]=z;}for(int x=0;x<N;x++){neg[x]=mul[4][x];for(int y=0;y<N;y++){int z=0;for(int j=0;j<4;j++)z+=mod(a4[x][j]+a4[y][j])*pw[j];ad[x][y]=z;}}
 fill(proj,proj+N,-1);int pc=0;for(int x=1;x<N;x++)if(proj[x]<0){for(int r=1;r<5;r++)proj[mul[r][x]]=pc;pc++;}assert(pc==156);
 int W[16]{};for(int w=0;w<16;w++)for(int i=0;i<12;i++)W[w]|=(__builtin_popcount(w&(i+4))&1)<<i;
 map<int,vector<int>>C;for(int x=0;x<4096;x++)if(__builtin_popcount(x)==3){int key=x;for(int w:W)key=min(key,x^w);C[key].push_back(x);}for(auto&c:C){classes.push_back(c.second);if(c.second.size()==1)good.push_back(c.second[0]);}assert(classes.size()==116&&good.size()==28);
}
void loadProfiles(const char*path){ifstream in(path);int n;while(in>>n){vector<array<int,12>>o(n);for(auto&d:o)for(int&i:d)in>>i;profiles.push_back(o);}assert(profiles.size()==322);}
void setupReq(){for(int s=0;s<4096;s++){int w=0;for(int i=0;i<12;i++)if(s>>i&1)w+=m[i];weight[s]=w;int best=0;for(int x:good)best=max(best,__builtin_popcount(x&s));req[s]=(w+best+3)/4;if(w>=7)req[s]=max(req[s],3);if(w>=10)req[s]=4;}
 for(auto&o:profiles){bool ok=true;for(int i=0;i<12;i++)if(o[0][i]+m[i]<0||o[0][i]>m[i]+1-(i==mark)){ok=false;break;}if(!ok)continue;for(int s=0;s<4096;s++){int b=99;for(auto&d:o){int z=0;for(int i=0;i<12;i++)if(s>>i&1)z+=d[i];b=min(b,z);}req[s]=max(req[s],(weight[s]+b+3)/4);}}
}
P multiply(const P&A,int d,int y){P B{};for(int k=0;k<nmon[d];k++){int x=moncap[d][k];if(A[x])for(int j=0;j<4;j++)if(a4[y][j]&&a4[x][j]<CAP[j])B[x+pw[j]]=(B[x+pw[j]]+A[x]*a4[y][j])%5;}return B;}
bool complete(const vector<int>&cl,int known){for(int x:cl)if(x&~known)return false;return true;}
bool usable(const vector<int>&cl){if(cl.size()==1)return true;for(int x:cl)if(x&1)return false;return true;}
int rankSmall(vector<int>v){int A[4][4]{},piv=0;for(int x:v){int r[4];copy(a4[x],a4[x]+4,r);for(int j=0;j<4;j++)if(r[j]){if(!A[j][j]){int k[]={0,1,3,2,4};for(int l=j;l<4;l++)A[j][l]=mod(r[l]*k[r[j]]);piv++;break;}int a=r[j];for(int l=j;l<4;l++)r[l]=mod(r[l]-a*A[j][l]);}}return piv;}
// Check the known product and all complete cubic/singleton rows in a
// homogeneous residual factor of degree rem. No factorization assumption.
bool topLinear(const array<int,12>&ys,int known,int basis,int rem){int d=6-rem;assert(d>=0&&rem>=0);P A{};A[0]=1;int k=0;for(int i=0;i<12;i++)if((known>>i&1)&&!(basis>>i&1))A=multiply(A,k++,ys[i]);assert(k==d);bool nz=false;for(int i=0;i<nmon[d];i++)nz|=A[moncap[d][i]]!=0;if(!nz)return false;
 int n=nmon[rem];assert(n<=20);unsigned char E[20][21]{};bool piv[20]{};int inv[]={0,1,3,2,4};auto insert=[&](unsigned char*r){for(int i=0;i<n;i++)if(r[i]){if(!piv[i]){int c=inv[r[i]];for(int j=i;j<=n;j++)E[i][j]=r[j]*c%5;piv[i]=true;return true;}int c=r[i];for(int j=i;j<=n;j++)r[j]=(r[j]+5-c*E[i][j]%5)%5;}return !r[n];};
 for(auto&cl:classes){if(!usable(cl)||!complete(cl,known))continue;unsigned char row[21]{};row[n]=3;for(int x:cl){P B=A;int t=d;for(int i=0;i<12;i++)if(x>>i&1)B=multiply(B,t++,ys[i]);for(int i=0;i<n;i++)row[i]=(row[i]+B[TOP-moncap[rem][i]])%5;}if(rem==0&&row[0]!=3)return false;if(!insert(row))return false;}
 for(int i=0;i<12;i++)if((known>>i&1)&&!(basis>>i&1)){P B=A;for(int j=0;j<3;j++)B=multiply(B,d+j,ys[i]); // e1,e2,e3 cubes vanish; e4 cube subtract
  for(int j=0;j<nmon[d];j++){int x=moncap[d][j];if(!a4[x][3])B[x+375]=mod(B[x+375]-a4[ys[i]][3]*A[x]);}
  unsigned char row[21]{};row[n]=mod(1-a4[ys[i]][0]-a4[ys[i]][1]-a4[ys[i]][2]-a4[ys[i]][3]);for(int j=0;j<n;j++)row[j]=B[TOP-moncap[rem][j]];if(rem==0&&row[0]!=row[n])return false;if(!insert(row))return false;
 }return true;}
// Independent literal zero-sum-prefix check and completion. No cubic
// criterion is used to accept a sequence; full actual group sums are checked.
int addg(int a,int b){return ((a/N)^(b/N))*N+ad[a%N][b%N];}
void finish(array<int,12>ys,int active){vector<int>S{0};bool seen[10000]{};seen[0]=true;for(int i=0;i<12;i++)if(active>>i&1){int v=(i+4)*N+ys[i],len=S.size(),z=0;for(int r=1;r<=num[i];r++){z=addg(z,v);for(int j=0;j<len;j++){int t=addg(z,S[j]);if(!t)return;if(!seen[t]){seen[t]=true;S.push_back(t);}}}}
 int a=-1,b=-1;for(int i=0;i<12;i++)if(!(active>>i&1)){if(a<0)a=i;else b=i;}assert(a>=0&&b>=0&&num[a]==1&&num[b]==1);vector<int>D,E;for(int v=1;v<N;v++){if(!seen[(a+4)*N+neg[v]])D.push_back(v);if(!seen[(b+4)*N+neg[v]])E.push_back(v);}for(int u:D)for(int v:E)if(!seen[((a+4)^(b+4))*N+neg[ad[u][v]]]){ys[a]=u;ys[b]=v;int sum=0;for(int i=0;i<12;i++)sum=ad[sum][mul[num[i]%5][ys[i]]];int z=neg[sum];if(!z||z==ys[mark])continue;terminal++;cout<<"SOLUTION "<<id0<<" outlier "<<z;for(int x:ys)cout<<' '<<x;cout<<endl;}
}
void prep(const array<int,7>&ba,int bs[4096]){for(int r=0;r<4096;r++){int b=0;for(int j=0;j<6;j++)if(counts[r][j]&1)b^=ba[j+1];bs[r]=b;}for(int j=0;j<3;j++)for(int e=0;e<2;e++){Mask M{};for(int r=1;r<4096;r++){int b=bs[r]^(e?ba[0]:0);if(b>>j&1)M[r>>6]|=1ull<<(r&63);}bp[j][e]=M;}}
void search(array<int,3>hi,array<int,7>act){
 int coord[16];fill(coord,coord+16,-1);int basis[4]={hi[0]+4,hi[1]+4,hi[2]+4,0};for(int j=0;j<8;j++){int b=0;for(int t=0;t<3;t++)if(j>>t&1)b^=basis[t];assert(coord[b]<0);coord[b]=j;}for(int b=1;b<16;b++)if(coord[b]<0){basis[3]=b;break;}for(int j=8;j<16;j++){int b=basis[3];for(int t=0;t<3;t++)if(j>>t&1)b^=basis[t];assert(coord[b]<0);coord[b]=j;}
 array<int,7>ba;for(int i=0;i<7;i++)ba[i]=coord[act[i]+4];int bs[4096];prep(ba,bs);
 int bm=(1<<hi[0])|(1<<hi[1])|(1<<hi[2])|(1<<act[0]);int gbase[]={hi[0],hi[1],hi[2],act[0]};array<int,12>base{};for(int i=0;i<4;i++)base[gbase[i]]=pw[i];int active=bm;for(int g:act)active|=1<<g;
 bool valid[6][625]{};for(int i=0;i<6;i++)for(int y=1;y<N;y++){int g=act[i+1];bool ok=true;for(int j=0;j<4;j++)if(neg[pw[j]]==y||((g/4==gbase[j]/4)&&proj[pw[j]]==proj[y]&&pw[j]!=y))ok=false;for(int s=0;s<16;s++){bool in=true;int mask=1<<g;for(int j=0;j<4;j++)if(s>>j&1)mask|=1<<gbase[j];else if(a4[y][j])in=false;if(in&&req[mask]>__builtin_popcount((unsigned)s))ok=false;}valid[i][y]=ok;}
 bool countOK[4096]{};for(int r=1;r<4096;r++){bool ok=true;for(int j=0;j<6;j++)if(counts[r][j]>num[act[j+1]])ok=false;countOK[r]=ok;}
 for(int w=0;w<15625;w++){
  int ws[7]={1};bool canonical=true;for(int i=1;i<7;i++){ws[i]=digits[w][i-1];if(act[i]<act[0]&&ws[i])canonical=false;}if(!canonical)continue;
  tested++;vector<int>rs;int hist[64]={};unsigned char par[4096]{};for(int r=1;r<4096;r++){if(!countOK[r])continue;int r0=(5-dotv[w][r])%5;if(r0>num[act[0]])continue;int b=bs[r]^((r0&1)?ba[0]:0);if(b&8)continue;par[r]=r0&1;rs.push_back(r);hist[support[r]]++;}
  int cnt[64]={};for(int s=0;s<64;s++)for(int t=0;t<64;t++)if(!(t&~s))cnt[s]+=hist[t];int order[6],S=0;for(int d=0;d<6;d++){int k=-1;for(int j=0;j<6;j++)if(!(S>>j&1)&&(k<0||cnt[S|(1<<j)]>cnt[S|(1<<k)]))k=j;order[d]=k;S|=1<<k;}
  vector<State>states{{0,0,0}};vector<int>xlist{0};S=0;int known=bm;
  for(int d=0;d<6&&!states.empty();d++){
   int idx=order[d],bit=1<<idx,step=pw[idx],g=act[idx+1];S|=bit;known|=1<<g;Mask vm[2]{};int n=0;for(int r:rs)if(!(support[r]&~S)&&(support[r]&bit)){vm[par[r]][r>>6]|=1ull<<(r&63);n++;}
   vector<int>words;for(int j=0;j<64;j++)if(vm[0][j]|vm[1][j])words.push_back(j);sort(words.begin(),words.end(),[&](int a,int b){return __builtin_popcountll(vm[0][a]|vm[1][a])>__builtin_popcountll(vm[0][b]|vm[1][b]);});
   int oldn=xlist.size();for(int k=1;k<5;k++)for(int i=0;i<oldn;i++)xlist.push_back(xlist[i]+k*step);int maxc[3]={};uint64_t full=n==64?~0ull:(n<64?((1ull<<n)-1):0);
   Mask odd[3]{},even[3]{};for(int j=0;j<3;j++)for(int k:words){odd[j][k]=(bp[j][0][k]&vm[0][k])|(bp[j][1][k]&vm[1][k]);even[j][k]=(vm[0][k]|vm[1][k])&~odd[j][k];}
   for(int j=0;j<3;j++)for(int x:xlist){int z=0;if(n<=64){uint64_t M=0;int shift=0;for(int k:words){uint64_t mask=vm[0][k]|vm[1][k],v=(baseSafe[x][0][k]&even[j][k])|(baseSafe[x][1][k]&odd[j][k]);M|=_pext_u64(v,mask)<<shift;shift+=__builtin_popcountll(mask);}allowed[j][x][0]=M;z=__builtin_popcountll(M);}else for(int k:words){auto v=(baseSafe[x][0][k]&even[j][k])|(baseSafe[x][1][k]&odd[j][k]);allowed[j][x][k]=v;z+=__builtin_popcountll(v);}maxc[j]=max(maxc[j],z);}
   if(maxc[0]+maxc[1]+maxc[2]<n){states.clear();break;}
   vector<State>next;
   for(auto&v:states){array<int,12>ys=base;for(int j=0;j<6;j++)if((S^bit)>>j&1)ys[act[j+1]]=digits[v[0]][j]+5*digits[v[1]][j]+25*digits[v[2]][j]+125*ws[j+1];
    // Candidate extension after exact new CRT constraints, with cheap fixed-basis
    // and pairwise label constraints. At last two levels impose all available
    // top-product and affine rows. These are necessary only.
    auto push=[&](int a,int b,int c,int x,int y,int z){int label=a+5*b+25*c+125*ws[idx+1];if(!valid[idx][label]){domain_reject[d]++;return;}for(int h=0;h<12;h++)if((known^(1<<g))>>h&1){if(ys[h]==neg[label]||(h/4==g/4&&proj[ys[h]]==proj[label]&&ys[h]!=label)){domain_reject[d]++;return;}}ys[g]=label;if(d>=3&&!topLinear(ys,known,bm,5-d)){linear_reject[d]++;return;}if(d==5){covers++;top_pass++;finish(ys,active);}else next.push_back({x,y,z});};
    for(int a=0;a<5;a++)for(int b=0;b<5;b++){int x=v[0]+a*step,y=v[1]+b*step;if(n<=64){uint64_t missing=full&~(allowed[0][x][0]|allowed[1][y][0]);for(int c=0;c<5;c++){int z=v[2]+c*step;if((allowed[2][z][0]&missing)==missing)push(a,b,c,x,y,z);}}else{Mask missing{};for(int k:words)missing[k]=(vm[0][k]|vm[1][k])&~(allowed[0][x][k]|allowed[1][y][k]);for(int c=0;c<5;c++){int z=v[2]+c*step;bool ok=true;for(int k:words)if((allowed[2][z][k]&missing[k])!=missing[k]){ok=false;break;}if(ok)push(a,b,c,x,y,z);}}}
   }
   stages[d]+=d==5?0:next.size();states.swap(next);
  }
 }
}
int main(int argc,char**argv){assert(argc>=3);init();loadProfiles(argv[2]);ifstream in(argv[1]);string profile,s;int index;while(in>>id0>>profile>>index>>s){assert(profile=="marked_222"&&s.size()==12&&s[0]=='1');array<int,3>hi;array<int,7>act;int h=0,a=0;for(int i=0;i<12;i++){m[i]=s[i]-'0';num[i]=2*m[i]+1-(i==0);if(m[i]==2)hi[h++]=i;else if(m[i]==1)act[a++]=i;else assert(!m[i]);}assert(h==3&&a==7);setupReq();long long prev=tested,oldcover=covers,oldterm=terminal;cerr<<"PATTERN "<<id0<<' '<<index<<' '<<s<<endl;for(int j=0;j<7;j++){auto b=act;swap(b[0],b[j]);search(hi,b);cerr<<"BASIS "<<id0<<' '<<j<<" tested "<<tested-prev<<" covers "<<covers-oldcover<<" terminal "<<terminal-oldterm<<endl;}cerr<<"DONE "<<id0<<" tested "<<tested-prev<<" covers "<<covers-oldcover<<" terminal "<<terminal-oldterm<<endl;if(terminal)break;}cerr<<"TOTAL tested "<<tested<<" covers "<<covers<<" terminal "<<terminal<<" stages ";for(auto x:stages)cerr<<x<<' ';cerr<<" linear ";for(auto x:linear_reject)cerr<<x<<' ';cerr<<" domain ";for(auto x:domain_reject)cerr<<x<<' ';cerr<<endl;}
