// Independent rank-four certificate for the Davenport C6^4 candidate.
// This enumerates row multisets rather than the author's ordered-row search,
// uses the symmetric trilinear permanent directly, and needs only six circuit
// types, not ten choices of an independent basis. No author code is imported.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using Mask=__uint128_t;
using Row=array<int,4>;
const Mask all=(Mask(1)<<81)-1;
int add[81][81],inv[81],digit[81][4];
Mask tripleOK[81][81],plusF[81],bit[81];
bool F[81];
int low(Mask m){assert(m);return uint64_t(m)?__builtin_ctzll(uint64_t(m)):64+__builtin_ctzll(uint64_t(m>>64));}
int sum4(const Row&r){return add[add[r[0]][r[1]]][add[r[2]][r[3]]];}
int plus3(int a,int b,int c){return add[add[a][b]][c];}
bool triples(const Row&r){for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(!(tripleOK[r[i]][r[j]]&bit[r[k]]))return false;return true;}
struct Record{Row y;array<Mask,4> signature;};
Record record(Row y){Record r{y,{0,0,0,0}};for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)r.signature[i^j]|=bit[add[y[i]][y[j]]];return r;}
array<Mask,4> allowed(const Row&r){array<Mask,4> a{0,all,all,all};for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)a[i^j]&=plusF[add[r[i]][r[j]]];return a;}
Mask inverseShift(Mask a,int x){Mask ans=0;while(a){int s=low(a);a&=a-1;ans|=bit[add[s][inv[x]]];}return ans;}
vector<int> binaryZero(){vector<int> out;for(int m=1;m<(1<<12)-1;m++){int x=0;for(int j=0;j<12;j++)if(m&(1<<j))x^=4+j;if(!x)out.push_back(m);}assert(out.size()==254);return out;}
vector<int> subsetSums(const array<int,5>&pairs){vector<int> s{0};for(int p:pairs){size_t n=s.size();for(size_t i=0;i<n;i++)s.push_back(add[s[i]][p]);}return s;}
bool codeCheck(const Row&A,const Row&B,const Row&D,const vector<int>&cz){int y[12];copy(A.begin(),A.end(),y);copy(B.begin(),B.end(),y+4);copy(D.begin(),D.end(),y+8);for(int m:cz){int s=0;while(m){int i=__builtin_ctz((unsigned)m);m&=m-1;s=add[s][y[i]];}if(!F[s])return false;}return true;}
// DP on the complete group F2^4 x F3^4, not on a polynomial.
// If a pair is split, either single endpoint gives a zero sum with other terms.
long long checkSplits(const array<int,5>&pairs,const Row&A,const Row&B,const Row&D){
 array<int,12> y;copy(A.begin(),A.end(),y.begin());copy(B.begin(),B.end(),y.begin()+4);copy(D.begin(),D.end(),y.begin()+8);
 long long checks=0;
 for(int omit=0;omit<5;omit++){
  array<bool,1296> reach{};reach[0]=true;
  auto step=[&](int g,int a){auto next=reach;for(int h=0;h<16;h++)for(int b=0;b<81;b++)if(reach[h*81+b])next[(h^g)*81+add[b][a]]=true;reach=next;};
  for(int j=0;j<5;j++)if(j!=omit)step(0,pairs[j]);for(int j=0;j<12;j++)step(4+j,y[j]);
  for(int g=4;g<16;g++)for(int x=0;x<81;x++){
   int z=add[pairs[omit]][inv[x]];checks++;
   if(!(reach[g*81+inv[x]]||reach[g*81+inv[z]])){
    cerr<<"SPLIT POSSIBLE: "<<omit<<" "<<g<<" "<<x<<"\n";abort();
   }
  }
 }
 return checks;
}
void prepare(int v){
 for(int a=0;a<81;a++){bit[a]=Mask(1)<<a;int t=a;for(int j=0;j<4;j++){digit[a][j]=t%3;t/=3;}}
 for(int a=0;a<81;a++)for(int b=0;b<81;b++){
  int t=0,k=1;for(int j=0;j<4;j++,k*=3)t+=(digit[a][j]+digit[b][j])%3*k;add[a][b]=t;if(t==0)inv[a]=b;
 }
 array<int,5> pairs{1,3,9,27,v};auto sums=subsetSums(pairs);fill(F,F+81,true);for(int s:sums)F[inv[s]]=false;
 for(int a=0;a<81;a++){
  plusF[a]=0;for(int b=0;b<81;b++)if(F[add[a][b]])plusF[a]|=bit[b];
 }
 for(int a=0;a<81;a++)for(int b=0;b<81;b++){
  // Coefficient of x1*x2*x3*x4 in L_v L_a L_b L_c.
  int coeff[4]{};for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++)if(i!=j&&i!=k&&j!=k)coeff[6-i-j-k]+=digit[v][i]*digit[a][j]*digit[b][k];
  Mask m=0;for(int c=0;c<81;c++){int s=0;for(int l=0;l<4;l++)s+=coeff[l]*digit[c][l];if(s%3==1)m|=bit[c];}tripleOK[a][b]=m;
 }
}
int main(int argc,char**argv){
 if(argc!=2){cerr<<"usage: verify_rank4 representative\n";return 2;}
 int v=atoi(argv[1]);assert(v==1||v==4||v==13||v==22||v==40||v==67);
 prepare(v);array<int,5> pairs{1,3,9,27,v};int Y=inv[subsetSums(pairs).back()];auto cz=binaryZero();
 array<vector<Record>,81> rows;long long nrows=0;
 for(int a=1;a<81;a++)for(int b=a;b<81;b++){
  Mask cc=tripleOK[a][b]&~(bit[b]-1);
  while(cc){int c=low(cc);cc&=cc-1;
   Mask dd=tripleOK[a][b]&tripleOK[a][c]&tripleOK[b][c]&~(bit[c]-1);
   while(dd){int d=low(dd);dd&=dd-1;Row r{a,b,c,d};int s=sum4(r);if(F[s]){rows[s].push_back(record(r));nrows++;}}
  }
 }
 cout<<"v="<<v<<" row multisets="<<nrows<<" Y="<<Y<<endl;
 // A is a lexicographically least sorted row, B is no larger than D after
 // sorting. The binary high-bit GL(2,2) permits every row permutation.
 // A sorted is allowed by a common low-bit AGL(2,2); then translate B's
 // low positions with A fixed so a minimum of B sits at position zero.
 // We deliberately use NO ternary multiset stabilizer.
 long long rowpairs=0,oriented=0,nonempty=0,dtested=0,survivors=0,splits=0;
 set<array<int,12>> seen;
 for(int sa=0;sa<81;sa++)for(const Record&ar:rows[sa]){
  const Row&A=ar.y;auto AP=allowed(A);
  for(int sb=0;sb<81;sb++){
   int sd=add[Y][inv[add[sa][sb]]];if(!F[sd]||!F[add[sa][sb]]||!F[add[sa][sd]]||!F[add[sb][sd]])continue;
   for(const Record&br:rows[sb]){
    const Row&Bs=br.y;if(Bs<A)continue;
    unsigned match[4]{};for(int d=1;d<4;d++)for(int e=1;e<4;e++)if((br.signature[e]&~AP[d])==0)match[d]|=1u<<e;
    if(!match[1]||!match[2]||!match[3])continue;
    rowpairs++;
    // Permuting low positions 1,2,3 fixes 0 and permutes the three
    // matching directions. Skip duplicate ordered rows, if any.
    array<int,3> perm{1,2,3};set<Row> done;
    do{
     if(!(match[1]>>perm[0]&1)||!(match[2]>>perm[1]&1)||!(match[3]>>perm[2]&1))continue;
     Row B{Bs[0],Bs[perm[0]],Bs[perm[1]],Bs[perm[2]]};if(!done.insert(B).second)continue;
     oriented++;
     // For each D low index k, the four cross triples (j,j^k,k)
     // independently impose one linear equation and one F-membership.
     array<Mask,4> dom;bool ok=true;
     for(int k=0;k<4;k++){
      dom[k]=all^1;for(int j=0;j<4;j++)dom[k]&=tripleOK[A[j]][B[j^k]]&plusF[add[A[j]][B[j^k]]];
      if(!dom[k]){ok=false;break;}
     }
     if(!ok)continue;nonempty++;
     auto BP=allowed(B);array<Mask,4> P{0,AP[1]&BP[1],AP[2]&BP[2],AP[3]&BP[3]};if(!P[1]||!P[2]||!P[3])continue;
     // Enumerate D0,D1,D2 from domains and pair constraints; total
     // forces D3. Check all remaining pair/triple constraints directly.
     for(Mask i=dom[0];i;i&=i-1){int x=low(i);
      for(Mask j=dom[1]&inverseShift(P[1],x);j;j&=j-1){int y=low(j);
       for(Mask k=dom[2]&inverseShift(P[2],x)&inverseShift(P[3],y)&tripleOK[x][y];k;k&=k-1){int z=low(k),t=add[sd][inv[plus3(x,y,z)]];
        if(!(dom[3]&bit[t]))continue;Row D{x,y,z,t};Row Ds=D;sort(Ds.begin(),Ds.end());if(Ds<Bs)continue;
        bool pass=true;for(int i1=0;i1<3;i1++)if(!(P[i1^3]&bit[add[D[i1]][D[3]]]))pass=false;
        if(!pass||!triples(D))continue;dtested++;
        if(!codeCheck(A,B,D,cz))continue;
        array<int,12> key;copy(A.begin(),A.end(),key.begin());copy(B.begin(),B.end(),key.begin()+4);copy(D.begin(),D.end(),key.begin()+8);
        if(!seen.insert(key).second)continue;survivors++;splits+=checkSplits(pairs,A,B,D);
        cout<<"survivor";for(int q:key)cout<<" "<<q;cout<<"\n";
       }
      }
     }
    }while(next_permutation(perm.begin(),perm.end()));
   }
  }
 }
 cout<<"v="<<v<<" rowpairs="<<rowpairs<<" oriented="<<oriented<<" nonempty="<<nonempty<<" dtested="<<dtested<<" survivors="<<survivors<<" splits="<<splits<<endl;
}
