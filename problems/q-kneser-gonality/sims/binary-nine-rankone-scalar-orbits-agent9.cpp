#include <bits/stdc++.h>
using namespace std;using U=unsigned;using Mat=array<U,9>;using U64=uint64_t;
U mul[32][32],tr[32],inv[32],X[16];Mat R[32];
void init(){for(U a=0;a<32;a++)for(U b=0;b<32;b++){U x=a,y=b,z=0;while(y){if(y&1)z^=x;y>>=1;x<<=1;if(x&32)x^=37;}mul[a][b]=z;}for(U a=0;a<32;a++){U x=a;for(int j=0;j<5;j++){tr[a]^=x;x=mul[x][x];}if(a)for(U b=1;b<32;b++)if(mul[a][b]==1)inv[a]=b;}for(U a=0;a<16;a++)X[a]=(a<<1)^tr[a<<1];for(U a=0;a<32;a++){for(int j=0;j<4;j++)R[a][j]=mul[a][X[1u<<j]];for(int j=0;j<5;j++)R[a][j+4]=mul[mul[a][a]][1u<<j]|((mul[a][1u<<j]>>1)<<5);}}
bool inv4(U p){U a[4]={};for(int i=0;i<4;i++){U x=(p>>(4*i))&15;while(x){int j=__builtin_ctz(x);if(!a[j]){a[j]=x;break;}x^=a[j];}if(!x)return false;}return true;}
bool nonsing(const Mat&A){U p[9]={};for(U v:A){while(v){int j=__builtin_ctz(v);if(!p[j]){p[j]=v;break;}v^=p[j];}if(!v)return false;}return true;}
Mat xr(const Mat&A,const Mat&B){Mat Z;for(int j=0;j<9;j++)Z[j]=A[j]^B[j];return Z;}
Mat scale(const Mat&N,U s){Mat A{};for(int j=0;j<4;j++)A[j]=mul[s][N[j]&31]|(N[j]&480);for(int j=0;j<5;j++){U w=mul[s][1u<<j],v=0;for(int k=0;k<5;k++)if(w>>k&1)v^=N[4+k];A[4+j]=mul[s][v&31]|(v&480);}return A;}
U pcode(const Mat&A){U p=0;for(int i=0;i<4;i++)p|=(A[i]>>5)<<(4*i);return p;}
bool compat(const Mat&A){for(auto&B:R)if(!nonsing(xr(A,B)))return false;return true;}
void print(const Mat&N){for(U x:N)cout<<" "<<x;cout<<"\n";}
int main(){init();vector<U> ps;for(U p=1;p<65536;p++)if(inv4(p))ps.push_back(p);vector<Mat> found;U64 count=0;for(U c=1;c<32;c++)for(U h=1;h<32;h++)if(tr[mul[h][inv[c]]]){Mat N{};for(int i=0;i<4;i++)N[i]=mul[c][X[1u<<i]];for(int j=0;j<5;j++){U w=1u<<j;N[j+4]=(w>>1)<<5;if(tr[mul[mul[h][inv[c]]][w]])N[j+4]^=h;}
 // a=c low block must be nonsingular, rank-one determinant test.
 if(tr[mul[mul[h][h]][mul[inv[c]][mul[inv[c]][inv[c]]]]])continue;
 for(U p:ps){count++;for(int i=0;i<4;i++)N[i]=(N[i]&31)|(((p>>(4*i))&15)<<5);if(compat(N)){for(U s=2;s<32;s++)assert(nonsing(xr(N,scale(N,s))));found.push_back(N);if(found.size()<12){cout<<"ORBIT c="<<c<<" h="<<h<<" p="<<p;print(N);}}}}
 cout<<"TOTAL tested="<<count<<" compatible scalar orbits="<<found.size()<<endl;map<U,vector<int>> by;for(int i=0;i<int(found.size());i++)by[pcode(found[i])].push_back(i);cout<<"P TYPES "<<by.size()<<endl;
 U64 checked=0;int best=100;for(int i=0;i<int(found.size());i++)for(int j=i+1;j<int(found.size());j++){if(!inv4(pcode(found[i])^pcode(found[j])))continue;checked++;int bad=0;for(U s=1;s<32;s++){bad+=!nonsing(xr(found[i],scale(found[j],s)));if(bad>=best)break;}if(bad<best){best=bad;cout<<"BEST BAD "<<bad<<" checked "<<checked<<endl;print(found[i]);print(found[j]);if(!bad){cout<<"PAIR PASS\n";return 0;}}}
 cout<<"DONE checked="<<checked<<" bestbad="<<best<<endl;}
