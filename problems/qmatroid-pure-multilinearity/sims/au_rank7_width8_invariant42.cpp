#include <array>
#include <vector>
#include <set>
#include <map>
#include <iostream>
#include <cassert>
#include <algorithm>
#include <cstdint>
#include <bitset>
#include <functional>
using namespace std;
int M[16][16],iv[16],Tr[16];
int mul(int a,int b){int r=0;while(b){if(b&1)r^=a;b>>=1;a<<=1;if(a&16)a^=19;}return r;}
int rank4(array<int,4> a){int r=0;for(int j=0;j<4;j++){int k=r;while(k<4&&!(a[k]>>j&1))k++;if(k==4)continue;swap(a[r],a[k]);for(int i=0;i<4;i++)if(i!=r&&(a[i]>>j&1))a[i]^=a[r];r++;}return r;}
int plane(int a,int b){assert(a&&b&&a!=b);return (1<<a)|(1<<b)|(1<<(a^b));}
int orbit[65536],orbsize[3];uint64_t kernelPlanes[4096];vector<int> planes;
int F[4096]; // mask of kernel plane orbits, -1 if rank below 2
vector<pair<int,int>> good[16];
int av[16],bv[16];
uint64_t nodes[5],total,passCounts,passHall,passTriples,passFour,passSpread;uint64_t maxFour=0;map<int,uint64_t> fourHist;map<array<int,4>,uint64_t> hist;
array<int,4> matrixRows(int f){return {0,f&15,f>>4&15,f>>8&15};}
int ev(array<int,4> f,int p){int z=0;for(int i=0;i<4;i++)if(p>>i&1)z^=f[i];return z;}
struct Four {bitset<256> set; array<int,3> c{};};
vector<Four> four;
int cls[256];
int goal[3];
void listFour(vector<int> &span,int piv,int last){
 if(span.size()==16){Four x;for(int z:span)if(z){x.set.set(z);if(cls[z]>=0)x.c[cls[z]]++;}for(int j=0;j<3;j++)if(x.c[j]>goal[j])return;four.push_back(x);return;}
 for(int h=last+1;h<8;h++)for(int v=1<<h;v<1<<(h+1);v++)if(!(v&piv)&&cls[v]!=-2){bool ok=true;for(int z:span)if(cls[v^z]==-2){ok=false;break;}if(!ok)continue;int n=span.size();for(int i=0;i<n;i++)span.push_back(span[i]^v);listFour(span,piv|(1<<h),h);span.resize(n);}
}
bool spread(vector<int> cand, int n,array<int,3> c){
 if(n==0)return true;
 if((int)cand.size()<n)return false;
 // A 15n-point disjoint set must fit in the union of remaining candidate points.
 bitset<256> un;for(int i:cand)un|=four[i].set;if(un.count()<(size_t)(15*n))return false;
 for(int k=0;k<=(int)cand.size()-n;k++){int i=cand[k];array<int,3> d=c;bool ok=true;for(int j=0;j<3;j++){d[j]+=four[i].c[j];if(d[j]>goal[j])ok=false;}if(!ok)continue;vector<int> next;for(int t=k+1;t<(int)cand.size();t++){int l=cand[t];if((four[i].set&four[l].set).none())next.push_back(l);}if(spread(move(next),n-1,d))return true;}
 return false;
}
void check(){
 total++;
 // Construct L as orthogonal to E in 12-bit normalized coordinates. For each f, test four trace equations.
 int masks[4];for(int i=0;i<4;i++){int z=1<<i,a=av[z],b=bv[z],c=M[iv[8]][z^M[2][a]^M[4][b]];int m=0;for(int j=0;j<12;j++){int t=1<<(j%4);int v=j<4?a:j<8?b:c;if(Tr[M[t][v]])m|=1<<j;}masks[i]=m;}
 vector<int> L={0}; // enumerate by row elimination for kernel
 int pivot[4],r=0;for(int j=0;j<12;j++){int k=r;while(k<4&&!(masks[k]>>j&1))k++;if(k==4)continue;swap(masks[r],masks[k]);for(int i=0;i<4;i++)if(i!=r&&(masks[i]>>j&1))masks[i]^=masks[r];pivot[r]=j;r++;if(r==4)break;}assert(r==4);
 for(int j=0;j<12;j++){bool p=false;for(int i=0;i<4;i++)p|=pivot[i]==j;if(p)continue;int x=1<<j;for(int i=0;i<4;i++)if(masks[i]>>j&1)x|=1<<pivot[i];int n=L.size();for(int i=0;i<n;i++)L.push_back(L[i]^x);}
 assert(L.size()==256);array<int,4> count{};for(int f:L)if(f){assert(F[f]>=0);if(F[f]==0)count[0]++;else if(!(F[f]&(F[f]-1)))count[__builtin_ctz(F[f])+1]++;}hist[count]++;
 for(int j=0;j<3;j++)if(count[j+1]+count[0]<3*orbsize[j])return;passCounts++;
 int def=0;for(int j=0;j<3;j++)def+=max(0,3*orbsize[j]-count[j+1]);if(def>count[0])return;passHall++;
 // A given E has a 2D subspace of top pairs. Every point in the required disjoint union of such lines must be contained in some line entirely in its good set.
 int elig[3]={};for(int j=0;j<3;j++){vector<int> v;for(int f:L)if(f && (F[f]&~(1<<j))==0)v.push_back(f);for(int f:v){bool ok=false;for(int g:v)if(g!=f&&(F[f^g]&~(1<<j))==0&&(orbsize[j]==5||!(kernelPlanes[f]&kernelPlanes[g]))){if(orbsize[j]!=5)assert(!(kernelPlanes[f]&kernelPlanes[f^g])&&!(kernelPlanes[g]&kernelPlanes[f^g]));ok=true;break;}elig[j]+=ok;}if(elig[j]<3*orbsize[j])return;}
 passTriples++;
 for(int i=1;i<256;i++){int m=F[L[i]];cls[i]=m==0?-1:((m&(m-1))?-2:__builtin_ctz(m));}cls[0]=-1;
 for(int j=0;j<3;j++)goal[j]=3*orbsize[j];four.clear();vector<int> sp={0};listFour(sp,0,-1);fourHist[four.size()]++;maxFour=max(maxFour,(uint64_t)four.size());if(four.size()<7)return;
 bitset<256> un;for(auto &x:four)un|=x.set;if(un.count()<105)return;for(int j=0;j<3;j++){int n=0;for(int i=1;i<256;i++)if(un.test(i)&&(cls[i]==j||cls[i]==-1))n++;if(n<goal[j])return;}passFour++;
 vector<int> cand;for(int i=0;i<(int)four.size();i++)cand.push_back(i);if(!spread(move(cand),7,{}))return;passSpread++;
 if(passSpread<=10){cout<<"SURV "<<count[0]<<","<<count[1]<<","<<count[2]<<","<<count[3]<<" four="<<four.size()<<" A=";for(int i=0;i<4;i++)cout<<av[1<<i]<<",";cout<<" B=";for(int i=0;i<4;i++)cout<<bv[1<<i]<<",";cout<<"\n";}
}
void dfs(int d){nodes[d]++;if(d==4){check();return;}int s=1<<d;for(auto [a,b]:good[s]){bool ok=true;for(int i=1;i<s;i++){int z=s^i,aa=a^av[i],bb=b^bv[i],cc=M[iv[8]][z^M[2][aa]^M[4][bb]];if(rank4({z,aa,bb,cc})!=4){ok=false;break;}}if(!ok)continue;for(int i=0;i<s;i++){av[s+i]=a^av[i];bv[s+i]=b^bv[i];}dfs(d+1);}}
int main(){for(int a=0;a<16;a++)for(int b=0;b<16;b++)M[a][b]=mul(a,b);for(int a=1;a<16;a++)for(int b=1;b<16;b++)if(M[a][b]==1)iv[a]=b;for(int a=0;a<16;a++){int b=M[a][a],c=M[b][b],d=M[c][c];Tr[a]=a^b^c^d;assert(Tr[a]<2);}
 fill(orbit,orbit+65536,-1);int orbs=0;for(int a=1;a<16;a++)for(int b=a+1;b<16;b++){int m=plane(a,b);if(orbit[m]>=0)continue;set<int> o;for(int c=1;c<16;c++)o.insert(plane(M[a][c],M[b][c]));assert(orbs<3);orbsize[orbs]=o.size();for(int p:o)orbit[p]=orbs;orbs++;}assert(orbs==3);for(int m=0;m<65536;m++)if(orbit[m]>=0)planes.push_back(m);assert(planes.size()==35);cout<<"orbits ";for(int s:orbsize)cout<<s<<",";cout<<"\n";
 for(int f=0;f<4096;f++){int m=0;auto a=matrixRows(f);for(int w=0;w<16;w++){int ker=0;for(int p=1;p<16;p++)if(ev(a,p)==M[p][w])ker|=1<<p;int n=__builtin_popcount((unsigned)ker);if(n>=7){m=-1;break;}if(n==3){assert(orbit[ker]>=0);m|=1<<orbit[ker];kernelPlanes[f]|=1ull<<(find(planes.begin(),planes.end(),ker)-planes.begin());}}F[f]=m;}
 for(int z=1;z<16;z++)for(int a=0;a<16;a++)for(int b=0;b<16;b++){int c=M[iv[8]][z^M[2][a]^M[4][b]];if(rank4({z,a,b,c})==4)good[z].push_back({a,b});}cout<<"good "<<good[1].size()<<"\n";
 dfs(0);cout<<"nodes ";for(auto n:nodes)cout<<n<<",";cout<<" total="<<total<<" count="<<passCounts<<" hall="<<passHall<<" triples="<<passTriples<<" four="<<passFour<<" spread="<<passSpread<<" maxFour="<<maxFour<<" hist="<<hist.size()<<"\n";for(auto &[k,n]:fourHist)cout<<"FOUR "<<k<<":"<<n<<"\n";for(auto &[c,n]:hist){if(n>0)cout<<"H "<<c[0]<<","<<c[1]<<","<<c[2]<<","<<c[3]<<":"<<n<<"\n";}
}
