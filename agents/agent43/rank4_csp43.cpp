// Independent rank-four type-B search: no ternary stabilizer, incremental
// propagation of linear trilinear-form constraints into the third row.
#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <cassert>
using namespace std;
using Mask=unsigned __int128; using Row=array<int,4>; using Vec=array<int,4>;
const Mask ALL=(Mask(1)<<81)-1, NZ=ALL^1;
int add3[81][81],neg[81],dot[81][81],tf[81][81]; Vec dig[81]; bool allowed[81];
Mask plusAllowed[81],linearOne[81],tripleOK[81][81],ge[81];
vector<int> circuits;
int take(Mask& x){uint64_t t=x;int b=t?__builtin_ctzll(t):64+__builtin_ctzll(uint64_t(x>>64));x&=x-1;return b;}
int sum4(const Row&r){return add3[add3[r[0]][r[1]]][add3[r[2]][r[3]]];}
int enc(Vec x){return x[0]+3*x[1]+9*x[2]+27*x[3];}
Mask pairdom(const Row& r,int d,int x){Mask ans=NZ;for(int i=0;i<4;i++)if(i<(i^d))ans&=plusAllowed[add3[x][add3[r[i]][r[i^d]]]];return ans;}
bool rowOK(const Row&r){for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(dot[tf[r[i]][r[j]]][r[k]]!=1)return false;return allowed[sum4(r)];}
struct Stats{long long A=0,Bpre=0,B=0,D=0,full=0,split=0;};
// Check the full compressed minimal zero-sum sequence independently, then
// every split by actual group subset-sum dynamic programming.
using Seq=vector<pair<int,int>>;
array<bool,1296> reach(const Seq&seq){array<bool,1296> R{};R[0]=true;for(auto [g,x]:seq){auto next=R;for(int a=0;a<1296;a++)if(R[a])next[81*((a/81)^g)+add3[a%81][x]]=true;R=next;}return R;}
int splitcheck(int v,const Row&A,const Row&B,const Row&D){Seq seq{{0,1},{0,3},{0,9},{0,27},{0,v}};for(auto r:{A,B,D})for(int y:r)seq.emplace_back(int(seq.size()-5+4),y); // labels 4..15
 int totalB=0,totalT=0;array<bool,1296> R{};R[0]=true;for(size_t i=0;i<seq.size();i++){auto [g,x]=seq[i];assert(!R[81*g+neg[x]] || i+1==seq.size());totalB^=g;totalT=add3[totalT][x];auto next=R;for(int a=0;a<1296;a++)if(R[a])next[81*((a/81)^g)+add3[a%81][x]]=true;R=next;}assert(totalB==0&&totalT==0);
 int count=0;for(int i=0;i<5;i++){Seq rem=seq;int s=rem[i].second;rem.erase(rem.begin()+i);auto R=reach(rem);for(int g=4;g<16;g++)for(int x=0;x<81;x++){int y=add3[s][neg[x]];if(!R[81*g+neg[x]]&&!R[81*g+neg[y]]){cerr<<"SPLIT POSSIBLE: v="<<v<<" pair="<<i<<" g="<<g<<" x="<<x<<"\n";exit(4);}++count;}}
 return count;
}
void prep(int v){for(int a=0;a<81;a++){int u=a;for(int j=0;j<4;j++){dig[a][j]=u%3;u/=3;}ge[a]=ALL&~((Mask(1)<<a)-1);}for(int a=0;a<81;a++)for(int b=0;b<81;b++){Vec c{};int d=0;for(int j=0;j<4;j++){c[j]=(dig[a][j]+dig[b][j])%3;d+=dig[a][j]*dig[b][j];}add3[a][b]=enc(c);dot[a][b]=d%3;if(!add3[a][b])neg[a]=b;}
 for(int x=0;x<81;x++){allowed[x]=true;linearOne[x]=0;for(int y=0;y<81;y++)if(dot[x][y]==1)linearOne[x]|=Mask(1)<<y;}
 const int pairs[]={1,3,9,27,v};for(int m=0;m<32;m++){int sum=0;for(int i=0;i<5;i++)if(m>>i&1)sum=add3[sum][pairs[i]];allowed[neg[sum]]=false;}
 for(int a=0;a<81;a++){plusAllowed[a]=0;for(int b=0;b<81;b++)if(allowed[add3[a][b]])plusAllowed[a]|=Mask(1)<<b;}
 // q(t)=prod(1+t_i)-prod(1+t_i-v_i). Its homogeneous cubic part is
 // sum_i v_i prod_{j!=i} t_j. Psi is the symmetric polarization.
 for(int a=0;a<81;a++)for(int b=0;b<81;b++){Vec l{};for(int c=0;c<4;c++){int s=0;for(int i=0;i<4;i++)if(i!=c)for(int j=0;j<4;j++)if(j!=c&&j!=i){int k=6-c-i-j;s+=dig[v][i]*dig[a][j]*dig[b][k];}l[c]=s%3;}tf[a][b]=enc(l);tripleOK[a][b]=linearOne[tf[a][b]];}
 // Independently check every proper binary-zero subset, not only minimal circuits.
 for(int m=1;m<4095;m++){int a=0;for(int j=0;j<12;j++)if(m>>j&1)a^=j+4;if(a==0)circuits.push_back(m);}assert(circuits.size()==254);
}
bool fullOK(const Row&A,const Row&B,const Row&D){int y[12];for(int j=0;j<4;j++){y[j]=A[j];y[j+4]=B[j];y[j+8]=D[j];}for(int m:circuits){int s=0;for(int j=0;j<12;j++)if(m>>j&1)s=add3[s][y[j]];if(!allowed[s])return false;}return true;}
// Choose a lexicographically smallest sorted row as A (row permutation),
// sort A via AGL(2,2), and translate B so its minimal entry occurs at 0.
// This uses only binary automorphisms, no ternary stabilizer assumption.
bool notSmaller(Row r,const Row&A){sort(r.begin(),r.end());return r>=A;}
int main(int argc,char**argv){int v=argc>1?atoi(argv[1]):22;int lo=argc>2?atoi(argv[2]):1,hi=argc>3?atoi(argv[3]):81;prep(v);int Y=neg[add3[40][v]]; // sum e_i = 40
 Stats st;Row A,B,D;for(A[0]=lo;A[0]<hi;A[0]++)for(A[1]=A[0];A[1]<81;A[1]++){Mask a2=tripleOK[A[0]][A[1]]&ge[A[1]];while(a2){A[2]=take(a2);Mask a3=tripleOK[A[0]][A[1]]&tripleOK[A[0]][A[2]]&tripleOK[A[1]][A[2]]&ge[A[2]];while(a3){A[3]=take(a3);int sa=sum4(A);if(!allowed[sa])continue;++st.A;
 // Precompute allowed B/D partners from the binary 2+2 zero sets.
 Mask pairAB[4][81]{};for(int d=1;d<4;d++)for(int b=1;b<81;b++)pairAB[d][b]=pairdom(A,d,b);
 // With B[j] selected, each D[k] is constrained by cross-triple
 // (A[j xor k],B[j],D[k]). Intersect domains *during* B search.
 auto update=[&](array<Mask,4> Q,int j,int b){for(int k=0;k<4;k++){int a=A[j^k];Q[k]&=tripleOK[a][b]&plusAllowed[add3[a][b]];}return Q;};
 auto nonempty=[](const array<Mask,4>&q){return q[0]&&q[1]&&q[2]&&q[3];};
 for(B[0]=A[0];B[0]<81;B[0]++){auto Q0=update({NZ,NZ,NZ,NZ},0,B[0]);if(!nonempty(Q0))continue;Mask bs1=pairAB[1][B[0]]&ge[B[0]];while(bs1){B[1]=take(bs1);auto Q1=update(Q0,1,B[1]);if(!nonempty(Q1))continue;Mask bs2=pairAB[2][B[0]]&pairAB[3][B[1]]&tripleOK[B[0]][B[1]]&ge[B[0]];while(bs2){B[2]=take(bs2);auto Q2=update(Q1,2,B[2]);if(!nonempty(Q2))continue;++st.Bpre;Mask bs3=pairAB[3][B[0]]&pairAB[2][B[1]]&pairAB[1][B[2]]&tripleOK[B[0]][B[1]]&tripleOK[B[0]][B[2]]&tripleOK[B[1]][B[2]]&ge[B[0]];while(bs3){B[3]=take(bs3);if(!notSmaller(B,A))continue;int sb=sum4(B);if(!allowed[sb]||!allowed[add3[sa][sb]])continue;auto Q=update(Q2,3,B[3]);if(!nonempty(Q))continue;++st.B;
 int sd=add3[Y][neg[add3[sa][sb]]];if(!allowed[sd]||!allowed[add3[sa][sd]]||!allowed[add3[sb][sd]])continue;
 Mask q0=Q[0]&ge[A[0]];while(q0){D[0]=take(q0);Mask q1=Q[1]&pairAB[1][D[0]]&pairdom(B,1,D[0])&ge[A[0]];while(q1){D[1]=take(q1);Mask q2=Q[2]&pairAB[2][D[0]]&pairAB[3][D[1]]&pairdom(B,2,D[0])&pairdom(B,3,D[1])&tripleOK[D[0]][D[1]]&ge[A[0]];while(q2){D[2]=take(q2);D[3]=add3[sd][neg[add3[add3[D[0]][D[1]]][D[2]]]];Mask q3=Q[3]&pairAB[3][D[0]]&pairAB[2][D[1]]&pairAB[1][D[2]]&pairdom(B,3,D[0])&pairdom(B,2,D[1])&pairdom(B,1,D[2])&tripleOK[D[0]][D[1]]&tripleOK[D[0]][D[2]]&tripleOK[D[1]][D[2]]&ge[A[0]];if(!(q3>>D[3]&1)||!notSmaller(D,A))continue;++st.D;if(!fullOK(A,B,D))continue;++st.full;st.split+=splitcheck(v,A,B,D);cout<<"SURV "<<v<<" ";for(auto r:{A,B,D})for(int x:r)cout<<x<<" ";cout<<"\n";
 }}}
 }}}}
 }}}}
 cout<<"v="<<v<<" range="<<lo<<","<<hi<<" A="<<st.A<<" Bpre="<<st.Bpre<<" B="<<st.B<<" D="<<st.D<<" compressed="<<st.full<<" splits="<<st.split<<"\n";
}
