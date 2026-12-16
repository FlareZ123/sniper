// Exact bounded census of binary rank-seven spaces in F256^2 with weights 3^1,2^40.
// Every scalar class of the heavy 3-space and of a second 2-space is included.
// Pair-projection pigeonholes generate all possible quotient planes.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
struct Field {
 array<uint16_t,65536> mul{},slope{}; array<uint16_t,256> inv{};
 Field(){
  for(int a=0;a<256;a++)for(int b=0;b<256;b++){
   int x=a,y=b,z=0;while(y){if(y&1)z^=x;y>>=1;x<<=1;if(x&256)x^=0x11b;}mul[(a<<8)|b]=z;
  }
  for(int a=1;a<256;a++){for(int b=1;b<256;b++)if(M(a,b)==1){inv[a]=b;break;}assert(inv[a]);}
  for(int z=1;z<65536;z++)slope[z]=(z&255)?M(z>>8,inv[z&255]):256;
 }
 int M(int a,int b)const{return mul[(a<<8)|b];}
 int canon2(int b)const{return min({b,b^1,int(inv[b]),int(inv[b^1]),M(b,inv[b^1]),M(b^1,inv[b])});}
};
struct Candidate {int rep=0;uint32_t mask=0;array<uint16_t,24> key{};};
int main(int argc,char**argv){
 const double budget=argc>1?stod(argv[1]):60;
 auto start=chrono::steady_clock::now();
 Field F;set<array<int,8>> As;set<int> Bs;
 for(int a=2;a<256;a++)Bs.insert(F.canon2(a));
 for(int a=2;a<256;a++)for(int b=2;b<256;b++){
  if(b==a||b==(a^1))continue;
  array<int,8> A={0,1,a,a^1,b,b^1,a^b,a^b^1},best;best.fill(256);
  for(int z:A)if(z){array<int,8>C;for(int i=0;i<8;i++)C[i]=F.M(A[i],F.inv[z]);sort(C.begin(),C.end());best=min(best,C);}
  As.insert(best);
 }
 assert(As.size()==381&&Bs.size()==43);
 cout<<"field=F256 modulus=0x11b all255inverses=checked A_scalar_classes="<<As.size()<<" B_scalar_classes="<<Bs.size()<<"\n";
 long long cores=0,raw1=0,good1=0,raw2=0,good2=0,third=0,valid=0;
 array<long long,4> byR{};bool complete=true;
 for(const auto&A:As){
  for(int b:Bs){
   if(chrono::duration<double>(chrono::steady_clock::now()-start).count()>budget){complete=false;goto done;}
   ++cores;array<int,4>B={0,1,b,b^1};vector<int>S;for(int x:A)for(int y:B)S.push_back(x|(y<<8));
   array<int,257> base{},idx;idx.fill(-1);for(int z:S)if(z)++base[F.slope[z]];
   vector<int> singles;int heavy=0;
   for(int z:S)if(z&&base[F.slope[z]]==1){idx[F.slope[z]]=int(singles.size());singles.push_back(z);}
   for(int n:base){assert(n==0||n==1||n==3||n==7);heavy+=(n==3);}
   assert(base[0]==7&&base[256]==3);
   int r=0;while((1<<r)<heavy)++r;assert((1<<r)==heavy&&r<=2);++byR[r];
   int repair=8-heavy,newcount=32-2*repair;assert(int(singles.size())==3*repair&&newcount<=24);
   // A reduced binary basis for S, also used to choose canonical cosets.
   array<int,16> piv{};vector<int> basis;
   for(int z:S){int t=z;for(int bit=15;bit>=0;--bit)if(t&(1<<bit)){if(piv[bit])t^=piv[bit];else{piv[bit]=t;basis.push_back(t);break;}}}
   assert(basis.size()==5);
   auto reduce=[&](int z){for(int bit=15;bit>=0;--bit)if((z&(1<<bit))&&piv[bit])z^=piv[bit];return z;};
   auto paircosets=[&](int p,int q,vector<int>&out){
    int px=p&255,py=p>>8,qx=q&255,qy=q>>8,det=F.M(px,qy)^F.M(py,qx);assert(det);
    vector<int> span={0};
    for(int z:basis){int alpha=F.M(F.M(z&255,qy)^F.M(z>>8,qx),F.inv[det]);int v=reduce(F.M(alpha,px)|(F.M(alpha,py)<<8));
     if(find(span.begin(),span.end(),v)==span.end()){int n=span.size();for(int k=0;k<n;k++)span.push_back(span[k]^v);}
    }
    assert(span.size()==8);for(int v:span)if(v)out.push_back(v);
   };
   auto eval=[&](int c,Candidate&ans){
    if(!c)return false;ans.rep=c;ans.mask=0;ans.key.fill(65535);int nn=0,old=0;
    for(int z:S){int v=c^z;assert(v);int t=F.slope[v];if(base[t]>=3)return false;
     if(base[t]==1){ans.mask|=1u<<idx[t];++old;}else{if(nn==newcount)return false;ans.key[nn++]=t;}
    }
    if(nn!=newcount||__builtin_popcount(ans.mask)!=repair)return false;
    assert(old==2*repair);sort(ans.key.begin(),ans.key.begin()+nn);
    assert(adjacent_find(ans.key.begin(),ans.key.begin()+nn)==ans.key.begin()+nn);return true;
   };
   vector<int> first;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)paircosets(singles[i],singles[j],first);
   sort(first.begin(),first.end());first.erase(unique(first.begin(),first.end()),first.end());assert(first.size()<=42);raw1+=first.size();
   for(int c:first){Candidate C;if(!eval(c,C))continue;++good1;
    array<int,3> remaining{};int nr=0;for(int i=0;i<int(singles.size())&&nr<3;i++)if(!(C.mask&(1u<<i)))remaining[nr++]=singles[i];assert(nr==3);
    vector<int> second;for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)paircosets(remaining[i],remaining[j],second);
    sort(second.begin(),second.end());second.erase(unique(second.begin(),second.end()),second.end());assert(second.size()<=21);raw2+=second.size();
    for(int d:second){if(d==c)continue;Candidate D;if(!eval(d,D)||C.mask&D.mask||C.key!=D.key)continue;++good2;
     Candidate E;++third;if(!eval(c^d,E)||E.key!=C.key||(E.mask&C.mask)||(E.mask&D.mask))continue;
     assert((C.mask|D.mask|E.mask)==((1u<<singles.size())-1));
     array<int,257> full=base;for(int coset:{c,d,c^d})for(int z:S)++full[F.slope[coset^z]];
     int n2=0,n3=0;for(int n:full){assert(n==0||n==3||n==7);n2+=(n==3);n3+=(n==7);}assert(n2==40&&n3==1);
     ++valid;cout<<"WITNESS A=";for(int a:A)cout<<a<<',';cout<<" b="<<b<<" c="<<c<<" d="<<d<<"\n";
    }
   }
  }
 }
 done:
 cout<<"complete="<<complete<<" cores="<<cores<<" expected="<<381*43<<" r0="<<byR[0]<<" r1="<<byR[1]<<" r2="<<byR[2]
     <<" first_cosets="<<raw1<<" admissible_first="<<good1<<" second_cosets="<<raw2<<" compatible_second="<<good2<<" third_checks="<<third<<" valid_extensions="<<valid
     <<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 if(!complete)cout<<"INCOMPLETE: no exhaustive exclusion claimed.\n";
 if(complete)assert(cores==381*43);
 return complete?(valid?2:0):3;
}
