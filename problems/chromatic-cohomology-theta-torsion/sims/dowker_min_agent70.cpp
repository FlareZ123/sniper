// Independent rank-one dependency audit for the all-rank theorem.
// Generates sorted columns by prefix-equivalence groups, rather than filtering
// a list of row masks. Rank over F3 equals rational rank by the proved cap-4
// theorem (no odd torsion). All matrices are integral square boundary matrices.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;
using u64=uint64_t;
int a,b,da,db;
array<int,10> target, rem, prefix, row;
u64 nodes, leaves, accepted, hits;
int bit(int mask,int j){return (mask>>(b-1-j))&1;}
int pop(int mask){return __builtin_popcount((unsigned)mask);}
using Square=array<int,4>;
int rank2(const vector<Square>& squares){
 array<u64,64> basis{}; int rank=0;
 for(auto s:squares){u64 z=0; for(int p:s)z|=u64(1)<<p;
   while(z){int p=__builtin_ctzll(z);if(basis[p])z^=basis[p];else{basis[p]=z;++rank;break;}}
 }
 return rank;
}
// Signed ternary rows with disjoint positive/negative bitsets; addition
// modulo 3 is simultaneous at all edge coordinates.
struct Tri{u64 p=0,m=0;};
Tri neg(Tri x){return {x.m,x.p};}
Tri add(Tri x,Tri y){
 u64 zx=~(x.p|x.m), zy=~(y.p|y.m);
 return {(x.p&zy)|(zx&y.p)|(x.m&y.m), (x.m&zy)|(zx&y.m)|(x.p&y.p)};
}
int rank3(const vector<Square>& squares){
 array<Tri,64> basis{};int rank=0;
 for(auto s:squares){Tri z{(u64(1)<<s[0])|(u64(1)<<s[2]),(u64(1)<<s[1])|(u64(1)<<s[3])};
   while(z.p|z.m){int p=__builtin_ctzll(z.p|z.m);if((z.m>>p)&1)z=neg(z);
     if(basis[p].p|basis[p].m)z=add(z,neg(basis[p]));else{basis[p]=z;++rank;break;}
   }
 }
 return rank;
}
void leaf(){
 ++leaves; for(int j=0;j<b;++j)assert(rem[j]==0);
 for(int j=0;j<b;j++)for(int k=0;k<j;k++)if((prefix[j]&prefix[k])==prefix[j]||(prefix[j]&prefix[k])==prefix[k])return;
 ++accepted;
 int edge[10][10],m=0;
 for(int i=0;i<a;i++)for(int j=0;j<b;j++)if(bit(row[i],j))edge[i][j]=m++;
 assert(m<=64);
 vector<Square> squares;
 for(int i=0;i<a;i++)for(int k=i+1;k<a;k++)for(int j=0;j<b;j++)if(bit(row[i]&row[k],j))for(int l=j+1;l<b;l++)if(bit(row[i]&row[k],l))squares.push_back({edge[i][j],edge[k][j],edge[k][l],edge[i][l]});
 int p=rank2(squares),q=rank3(squares);assert(p<=q); // cap-four theorem
 if(p<q){++hits;cout<<"WITNESS "<<a<<","<<b<<","<<da<<","<<db<<" rank "<<p<<","<<q<<" rows";for(int i=0;i<a;i++)cout<<" "<<row[i];cout<<"\n";}
}
void rec(int i);
void choose(int i,int j,int need,int mask){
 if(need<0||need>b-j)return;
 if(j==b){
   if(need)return;
   int d=(i<a-da?4:3);
   if(i>0&&d==(i-1<a-da?4:3)&&mask>=row[i-1])return;
   for(int k=0;k<i;k++)if((mask&row[k])==mask||(mask&row[k])==row[k])return;
   row[i]=mask;
   for(int k=0;k<b;k++){rem[k]-=bit(mask,k);prefix[k]=(prefix[k]<<1)|bit(mask,k);assert(rem[k]>=0&&rem[k]<=a-i-1);}
   rec(i+1);
   for(int k=0;k<b;k++){rem[k]+=bit(mask,k);prefix[k]>>=1;}
   return;
 }
 int k=j+1;while(k<b&&target[k]==target[j]&&prefix[k]==prefix[j]){assert(rem[k]==rem[j]);++k;}
 int len=k-j;
 int lo=rem[j]==a-i?len:0, hi=rem[j]==0?0:len;
 int z=0;
 for(int c=0;c<=hi;c++){
   if(c>=lo)choose(i,k,need-c,mask|z);
   if(c<len)z|=1<<(b-1-j-c);
 }
}
void rec(int i){++nodes;if(i==a){leaf();return;}choose(i,0,i<a-da?4:3,0);}
void run(int aa,int bb,int dd,int ee){
 a=aa;b=bb;da=dd;db=ee;assert(4*a-da==4*b-db);nodes=leaves=accepted=hits=0;
 for(int j=0;j<b;j++){prefix[j]=0;target[j]=rem[j]=(j<b-db?4:3);if(target[j]>a)return;}
 rec(0);
 cout<<"DONE "<<a<<","<<b<<","<<da<<","<<db<<" nodes="<<nodes<<" leaves="<<leaves<<" accepted="<<accepted<<" hits="<<hits<<"\n";
}
int main(){for(int b=3;b<=8;b++){run(b+1,b,4,0);if(b>=4){run(b,b,2,2);run(b,b,0,0);}}}
