#include <array>
#include <vector>
#include <set>
#include <map>
#include <iostream>
#include <cassert>
#include <algorithm>
#include <cstdint>
#include <bitset>
using namespace std;
using Arr=array<int,16>;
int M[16][16],iv[16],Tr[16];
int mul(int a,int b){int r=0;while(b){if(b&1)r^=a;b>>=1;a<<=1;if(a&16)a^=19;}return r;}
int rank4(array<int,4> a){int r=0;for(int j=0;j<4;j++){int k=r;while(k<4&&!(a[k]>>j&1))k++;if(k==4)continue;swap(a[r],a[k]);for(int i=0;i<4;i++)if(i!=r&&(a[i]>>j&1))a[i]^=a[r];r++;}return r;}
int plane(int a,int b){assert(a&&b&&a!=b);return (1<<a)|(1<<b)|(1<<(a^b));}
int orbit[65536],orbsize[3],rep[3],idx[65536];vector<int> planes;
uint64_t kernelPlanes[4096];bool bad[4096];
vector<pair<int,int>> good[16];int av[16],bv[16];
uint64_t nodes[5];vector<array<int,256>> Ls;vector<array<int,8>> Ecols;
array<int,4> matrixRows(int f){return {0,f&15,f>>4&15,f>>8&15};}
int ev(array<int,4> f,int p){int z=0;for(int i=0;i<4;i++)if(p>>i&1)z^=f[i];return z;}
void check(){int masks[4];array<int,8> cols;for(int i=0;i<4;i++){int z=1<<i,a=av[z],b=bv[z],c=M[iv[8]][z^M[2][a]^M[4][b]];cols[i]=a;cols[i+4]=b;int m=0;for(int j=0;j<12;j++){int t=1<<(j%4);int v=j<4?a:j<8?b:c;if(Tr[M[t][v]])m|=1<<j;}masks[i]=m;}
 vector<int> L={0};int pivot[4],r=0;for(int j=0;j<12;j++){int k=r;while(k<4&&!(masks[k]>>j&1))k++;if(k==4)continue;swap(masks[r],masks[k]);for(int i=0;i<4;i++)if(i!=r&&(masks[i]>>j&1))masks[i]^=masks[r];pivot[r]=j;r++;if(r==4)break;}assert(r==4);
 for(int j=0;j<12;j++){bool p=false;for(int i=0;i<4;i++)p|=pivot[i]==j;if(p)continue;int x=1<<j;for(int i=0;i<4;i++)if(masks[i]>>j&1)x|=1<<pivot[i];int n=L.size();for(int i=0;i<n;i++)L.push_back(L[i]^x);}
 assert(L.size()==256);array<int,256> l;copy(L.begin(),L.end(),l.begin());for(int f:l)if(f)assert(!bad[f]);Ls.push_back(l);Ecols.push_back(cols);
}
void dfs(int d){nodes[d]++;if(d==4){check();return;}int s=1<<d;for(auto [a,b]:good[s]){bool ok=true;for(int i=1;i<s;i++){int z=s^i,aa=a^av[i],bb=b^bv[i],cc=M[iv[8]][z^M[2][aa]^M[4][bb]];if(rank4({z,aa,bb,cc})!=4){ok=false;break;}}if(!ok)continue;for(int i=0;i<s;i++){av[s+i]=a^av[i];bv[s+i]=b^bv[i];}dfs(d+1);}}
bitset<4096> allowed[3][35];
int Fr[4][16];
Arr alignTransform(const Arr& t,int a,int i,int j){Arr v;for(int p=0;p<16;p++)v[p]=Fr[j][M[t[M[a][Fr[i][p]]]][iv[t[a]]]];return v;}
int main(){for(int a=0;a<16;a++)for(int b=0;b<16;b++)M[a][b]=mul(a,b);for(int a=1;a<16;a++)for(int b=1;b<16;b++)if(M[a][b]==1)iv[a]=b;for(int a=0;a<16;a++){int b=M[a][a],c=M[b][b],d=M[c][c];Tr[a]=a^b^c^d;assert(Tr[a]<2);Fr[0][a]=a;Fr[1][a]=b;Fr[2][a]=c;Fr[3][a]=d;}
 fill(orbit,orbit+65536,-1);int orbs=0;for(int a=1;a<16;a++)for(int b=a+1;b<16;b++){int m=plane(a,b);if(orbit[m]>=0)continue;set<int> o;for(int c=1;c<16;c++)o.insert(plane(M[a][c],M[b][c]));assert(orbs<3);orbsize[orbs]=o.size();rep[orbs]=m;for(int p:o)orbit[p]=orbs;orbs++;}assert(orbs==3);for(int m=0;m<65536;m++)if(orbit[m]>=0){idx[m]=planes.size();planes.push_back(m);}assert(planes.size()==35);
 for(int f=0;f<4096;f++){auto a=matrixRows(f);for(int w=0;w<16;w++){int ker=0;for(int p=1;p<16;p++)if(ev(a,p)==M[p][w])ker|=1<<p;int n=__builtin_popcount((unsigned)ker);if(n>=7){bad[f]=true;break;}if(n==3){assert(orbit[ker]>=0);kernelPlanes[f]|=1ull<<idx[ker];}}}
 for(int j=0;j<3;j++)for(int pi=0;pi<35;pi++)if(orbit[planes[pi]]==j){int P=planes[pi],p=__builtin_ctz((unsigned)P),q=__builtin_ctz((unsigned)(P^(1<<p)));int E=rep[j]|1;int shift=0;for(int e=0;e<16;e++)if(E>>e&1)for(int e2=0;e2<16;e2++)if(E>>e2&1)shift|=1<<(M[q][e]^M[p][e2]);for(int h=0;h<4096;h++){auto a=matrixRows(h);int v=M[q][ev(a,p)]^M[p][ev(a,q)];if(!(shift>>v&1))allowed[j][pi].set(h);}}
 for(int z=1;z<16;z++)for(int a=0;a<16;a++)for(int b=0;b<16;b++){int c=M[iv[8]][z^M[2][a]^M[4][b]];if(rank4({z,a,b,c})==4)good[z].push_back({a,b});}dfs(0);cout<<"extensions "<<Ls.size()<<"\n";
 set<Arr> all,done;for(int a=2;a<16;a++)for(int b=1;b<16;b++)for(int c=1;c<16;c++)if(rank4({1,a,b,c})==4){Arr t;for(int p=0;p<16;p++)t[p]=ev({1,a,b,c},p);all.insert(t);}assert(all.size()==1344);
 int orbc=0;uint64_t totalSplit=0,totalNon=0;for(auto &t:all)if(!done.count(t)){set<Arr> orb;for(int a=1;a<16;a++)for(int i=0;i<4;i++)for(int j=0;j<4;j++)orb.insert(alignTransform(t,a,i,j));for(auto v:orb){assert(all.count(v));done.insert(v);}orbc++;
 int tau[35];for(int pi=0;pi<35;pi++){int P=planes[pi],p=__builtin_ctz((unsigned)P),q=__builtin_ctz((unsigned)(P^(1<<p)));tau[pi]=idx[plane(t[p],t[q])];}
 int F[4096]={},S[4096]={};for(int f=1;f<4096;f++)if(!bad[f]){uint64_t k=kernelPlanes[f],mapped=0;int m=0;while(k){int i=__builtin_ctzll(k);k&=k-1;int j=tau[i];mapped|=1ull<<j;m|=1<<orbit[planes[j]];}if(!m){F[f]=S[f]=7;}else if(!(m&(m-1))){F[f]=m;int j=__builtin_ctz(m);bitset<4096> h;h.set();while(mapped){int i=__builtin_ctzll(mapped);mapped&=mapped-1;h&=allowed[j][i];}if(h.any())S[f]=m;}}
 auto count=[&](const array<int,256>& l,int *A){int c[3]={},empty=0;for(int f:l)if(f){int m=A[f];if(m==7)empty++;else if(m)c[__builtin_ctz(m)]++;}int def=0;for(int j=0;j<3;j++)def+=max(0,3*orbsize[j]-c[j]);return def<=empty;};
 int ns=0,sp=0;for(auto& l:Ls){ns+=count(l,F);sp+=count(l,S);}totalSplit+=sp;totalNon+=ns;cout<<"align "<<orbc<<" orbit="<<orb.size()<<" columns="<<t[1]<<","<<t[2]<<","<<t[4]<<","<<t[8]<<" nonsplit="<<ns<<" split="<<sp<<"\n";
 }assert(done==all);cout<<"alignments="<<orbc<<" total nonsplit="<<totalNon<<" total split="<<totalSplit<<"\n";
}
