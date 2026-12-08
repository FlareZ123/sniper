#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
using namespace std; using M=unsigned __int128;
const M ALL=(M(1)<<81)-1, NZ=ALL^1;
int add[81][81],neg[81],q[81]; M good[81][81],shiftF[81],ge[81]; bool F[81];
int low(M x){uint64_t t=x;return t?__builtin_ctzll(t):64+__builtin_ctzll(uint64_t(x>>64));}
int plus3(int a,int b,int c){return add[add[a][b]][c];}
int sum4(const array<int,4>&a){return add[add[a[0]][a[1]]][add[a[2]][a[3]]];}
int mul(int k,int a){return k==0?0:k==1?a:neg[a];}
bool triples(const array<int,4>&a){return (good[a[0]][a[1]]>>a[2]&1)&&(good[a[0]][a[1]]>>a[3]&1)&&(good[a[0]][a[2]]>>a[3]&1)&&(good[a[1]][a[2]]>>a[3]&1);}
array<M,4> pairsets(const array<int,4>&a){array<M,4>B{0,ALL,ALL,ALL};for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)B[i^j]&=shiftF[add[a[i]][a[j]]];return B;}
M choices(M s,int a){M r=0;while(s){int v=low(s);s&=s-1;r|=M(1)<<add[v][neg[a]];}return r;}
// All linear automorphisms preserving the five pair sums as a multiset.
vector<array<int,81>> stabilizer(const array<int,5>&pairs){vector<array<int,81>>g;array<int,5>p{0,1,2,3,4};do{array<int,81>m;for(int a=0;a<81;a++){int n=a,v=0;for(int j=0;j<4;j++){v=add[v][mul(n%3,pairs[p[j]])];n/=3;}m[a]=v;}if(m[pairs[4]]!=pairs[p[4]])continue;array<bool,81>seen{};bool ok=1;for(int v:m){if(seen[v])ok=0;seen[v]=1;}if(ok)g.push_back(m);}while(next_permutation(p.begin(),p.end()));return g;}
bool canon(const array<int,4>&a,const vector<array<int,81>>&g){for(auto&m:g){array<int,4>b;for(int j=0;j<4;j++)b[j]=m[a[j]];sort(b.begin(),b.end());if(b<a)return false;}return true;}
int main(int argc,char**argv){int v=argc>1?atoi(argv[1]):40;int lo=argc>2?atoi(argv[2]):1,hi=argc>3?atoi(argv[3]):81;
for(int a=0;a<81;a++)for(int b=0;b<81;b++){int v=0,p=1;for(int j=0;j<4;j++,p*=3)v+=((a/p+b/p)%3)*p;add[a][b]=v;if(!v)neg[a]=b;}for(int a=0;a<81;a++)ge[a]=ALL&~((M(1)<<a)-1);
array<int,5>pairs{1,3,9,27,v};int T=0;for(int a:pairs)T=add[T][a];int Y=neg[T];for(int i=0;i<81;i++)F[i]=true;for(int m=0;m<32;m++){int s=0;for(int i=0;i<5;i++)if(m>>i&1)s=add[s][pairs[i]];q[s]+=(__builtin_popcount(m)&1)?-1:1;F[neg[s]]=false;}
for(int a=0;a<81;a++){q[a]=(q[a]%3+3)%3;for(int b=0;b<81;b++)if(F[add[a][b]])shiftF[a]|=M(1)<<b;}
for(int a=0;a<81;a++)for(int b=0;b<81;b++)for(int c=0;c<81;c++){int f=q[0]-q[neg[a]]-q[neg[b]]-q[neg[c]]+q[neg[add[a][b]]]+q[neg[add[a][c]]]+q[neg[add[b][c]]]-q[neg[plus3(a,b,c)]];if((f%3+3)%3==1)good[a][b]|=M(1)<<c;}
vector<int>C;for(int m=1;m<4095;m++){int s=0;for(int j=0;j<12;j++)if(m>>j&1)s^=j+4;if(!s)C.push_back(m);}auto G=stabilizer(pairs);cout<<"v "<<v<<" Y "<<Y<<" stab "<<G.size()<<" range "<<lo<<" "<<hi<<endl;
long long row1=0,row2=0,row3pre=0,row3=0,full=0,surv=0;array<int,4>A,B,D;for(A[0]=lo;A[0]<hi;A[0]++)for(A[1]=A[0];A[1]<81;A[1]++){M a2=good[A[0]][A[1]]&ge[A[1]]&NZ;while(a2){A[2]=low(a2);a2&=a2-1;M a3=good[A[0]][A[1]]&good[A[0]][A[2]]&good[A[1]][A[2]]&ge[A[2]]&NZ;while(a3){A[3]=low(a3);a3&=a3-1;int ra=sum4(A);if(!F[ra]||!canon(A,G))continue;row1++;auto P=pairsets(A);M Pshift[4][81]{};for(int d=1;d<4;d++)for(int a=1;a<81;a++)Pshift[d][a]=choices(P[d],a)&NZ;
 for(B[0]=1;B[0]<81;B[0]++){M b1=Pshift[1][B[0]]&ge[B[0]];while(b1){B[1]=low(b1);b1&=b1-1;M b2=Pshift[2][B[0]]&Pshift[3][B[1]]&good[B[0]][B[1]]&ge[B[0]];while(b2){B[2]=low(b2);b2&=b2-1;M b3=Pshift[3][B[0]]&Pshift[2][B[1]]&Pshift[1][B[2]]&good[B[0]][B[1]]&good[B[0]][B[2]]&good[B[1]][B[2]]&ge[B[0]];while(b3){B[3]=low(b3);b3&=b3-1;int rb=sum4(B);if(!F[rb]||!F[add[ra][rb]])continue;row2++;
 M Q[4]{NZ,NZ,NZ,NZ};bool ok=1;for(int k=0;k<4;k++){for(int j=0;j<4;j++)Q[k]&=good[A[j]][B[j^k]]&shiftF[add[A[j]][B[j^k]]];if(!Q[k]){ok=0;break;}}if(!ok)continue;row3pre++;auto PB=pairsets(B);array<M,4>R;for(int d=1;d<4;d++)R[d]=P[d]&PB[d];int rd=add[Y][neg[add[ra][rb]]];if(!F[rd])continue;
 M d0=Q[0];while(d0){D[0]=low(d0);d0&=d0-1;M d1=Q[1]&choices(R[1],D[0]);while(d1){D[1]=low(d1);d1&=d1-1;M d2=Q[2]&choices(R[2],D[0])&choices(R[3],D[1])&good[D[0]][D[1]];while(d2){D[2]=low(d2);d2&=d2-1;D[3]=add[rd][neg[plus3(D[0],D[1],D[2])]];if(!(Q[3]>>D[3]&1)||!(R[3]>>add[D[0]][D[3]]&1)||!(R[2]>>add[D[1]][D[3]]&1)||!(R[1]>>add[D[2]][D[3]]&1)||!triples(D))continue;row3++;
 int y[12];for(int j=0;j<4;j++){y[j]=A[j];y[j+4]=B[j];y[j+8]=D[j];}bool pass=1;for(int m:C){int s=0;for(int j=0;j<12;j++)if(m>>j&1)s=add[s][y[j]];if(!F[s]){pass=0;break;}}full++;if(pass){surv++;cout<<"SURV ";for(int a:y)cout<<a<<" ";cout<<endl;}
 }}}
 }}}}
 }}}
cout<<"row1 "<<row1<<" row2 "<<row2<<" nonempty row3 domains "<<row3pre<<" row3 "<<row3<<" full "<<full<<" survivors "<<surv<<endl;return 0;}
