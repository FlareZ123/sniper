#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using U=uint64_t;
const int MAX=63;
int n;U ALL;
inline U rot(U s,int k){if(k==0)return s;return ((s<<k)|(s>>(n-k)))&ALL;}
inline int bit(U s){return std::countr_zero(s);}
// Returns proper three-colourability by DSATUR, symmetry fixed at vertex 0.
bool colour(const std::vector<U>&g,U rem,U c0,U c1,U c2){if(!rem)return true;int v=-1,bs=-1,bd=-1,mask=0;U T=rem;while(T){int w=bit(T);T&=T-1;U N=g[w];int m=(bool(N&c0))|(bool(N&c1)<<1)|(bool(N&c2)<<2);int s=std::popcount((unsigned)m),d=std::popcount(N&rem);if(s==3)return false;if(s>bs||(s==bs&&d>bd)){v=w;bs=s;bd=d;mask=m;}}U x=U(1)<<v;rem^=x;if(!(mask&1)&&colour(g,rem,c0|x,c1,c2))return true;if(!(mask&2)&&colour(g,rem,c0,c1|x,c2))return true;if(!(mask&4)&&colour(g,rem,c0,c1,c2|x))return true;return false;}
// Orbit representative of triple {a,b,c}: lexicographic sorted cyclic gap sequence.
int tid[MAX][MAX][MAX];std::vector<std::array<int,3>> reps;
void init(){reps.clear();for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++){int p=b-a,q=c-b,r=n-c+a;auto z=std::min({std::array<int,3>{p,q,r},std::array<int,3>{q,r,p},std::array<int,3>{r,p,q},std::array<int,3>{r,q,p},std::array<int,3>{q,p,r},std::array<int,3>{p,r,q}});int id=-1;for(int j=0;j<(int)reps.size();j++)if(reps[j][1]==z[0]&&reps[j][2]==z[0]+z[1]){id=j;break;}if(id==-1){id=reps.size();reps.push_back({0,z[0],z[0]+z[1]});}tid[a][b][c]=tid[a][c][b]=tid[b][a][c]=tid[b][c][a]=tid[c][a][b]=tid[c][b][a]=id;}}
int game(const std::vector<U>&g,const U*F){std::vector<char> good(reps.size(),0),tri(reps.size(),0);int left=0;for(int i=0;i<(int)reps.size();i++){auto[a,b,c]=reps[i];bool t=((g[a]>>b)&1)&&((g[a]>>c)&1)&&((g[b]>>c)&1);tri[i]=t;if(g[a]&g[b]&g[c]){if(t)return 0;continue;}U B=(g[a]|rot(F[c-b],b))&(g[b]|F[c])&(g[c]|F[b])&~((U(1)<<a)|(U(1)<<b)|(U(1)<<c));if(B){if(t)return 0;continue;}good[i]=1;left++;}
 bool ch=true;while(ch&&left){ch=false;for(int i=0;i<(int)reps.size();i++)if(good[i]){auto[a,b,c]=reps[i];U T=ALL^((U(1)<<a)|(U(1)<<b)|(U(1)<<c));bool fail=false;while(T){int x=bit(T);T&=T-1;if(!((g[a]>>x)&1)&&good[tid[x][b][c]])continue;if(!((g[b]>>x)&1)&&good[tid[a][x][c]])continue;if(!((g[c]>>x)&1)&&good[tid[a][b][x]])continue;fail=true;break;}if(fail){if(tri[i])return 0;good[i]=0;left--;ch=true;}}}return left;}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):3,hi=argc>2?atoi(argv[2]):39;for(n=lo;n<=hi;n++){ALL=(U(1)<<n)-1;init();int m=n/2;std::vector<U> inv(m);for(int i=1;i<=m;i++)inv[i-1]=(U(1)<<i)|(U(1)<<(n-i));long long complete=0,k4free=0,local=0,win=0,non3=0;U s=0;auto start=std::chrono::steady_clock::now();for(U k=1;k<(U(1)<<m);k++){s^=inv[bit(k)]; // Gray code traversal of every inverse-pair subset.
 if(std::popcount(s)*std::popcount(s)<n-1)continue;
 U P[MAX];bool ok=true;for(int d=1;d<=m;d++){P[d]=s&rot(s,d);if(!P[d]){ok=false;break;}P[n-d]=rot(P[d],n-d);}if(!ok)continue;complete++;
 // A 4-clique translates to {0,a,b,c}; for each adjacent pair a,b in S,
 // a common neighbour c in S yields a K4.
 U T=s;while(T&&ok){int a=bit(T);T&=T-1;U B=T&rot(s,a);while(B){int b=bit(B);B&=B-1;if(B&rot(s,b)){ok=false;break;}}}if(!ok)continue;k4free++;
 U F[MAX];for(int d=1;d<n;d++){U f=0,R=P[d];while(R){int z=bit(R);R&=R-1;f|=rot(s,z);}F[d]=f;}
 T=s;while(T&&ok){int a=bit(T);T&=T-1;U B=T&rot(s,a);while(B){int b=bit(B);B&=B-1;U bad=(s|rot(F[b-a],a))&(rot(s,a)|F[b])&(rot(s,b)|F[a])&~(1|(U(1)<<a)|(U(1)<<b));if(bad){ok=false;break;}}}if(!ok)continue;local++;
 std::vector<U>g(n);for(int i=0;i<n;i++)g[i]=rot(s,i);int W=game(g,F);if(!W)continue;win++;if(!colour(g,ALL^1,1,0,0)){non3++;printf("FOUND n=%d S=%llu W=%d masks:",n,(unsigned long long)s,W);for(U x:g)printf("%llu,",(unsigned long long)x);puts("");return 0;}
 }
 auto ms=std::chrono::duration_cast<std::chrono::milliseconds>(std::chrono::steady_clock::now()-start).count();printf("n=%d subsets=%llu complete=%lld k4free=%lld local=%lld win=%lld non3=%lld ms=%lld\n",n,(unsigned long long)((U(1)<<m)-1),complete,k4free,local,win,non3,(long long)ms);fflush(stdout);}}
