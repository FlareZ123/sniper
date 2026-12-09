// Exact bounded census of binary rank-seven spaces in F_(2^n)^2 with weights 3^1,2^40.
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
 int n,Q,mod; vector<uint16_t> mul,slope,inv;
 Field(int degree,int polynomial):n(degree),Q(1<<n),mod(polynomial),mul(Q*Q),slope(Q*Q),inv(Q){
  for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){
   int x=a,y=b,z=0;while(y){if(y&1)z^=x;y>>=1;x<<=1;if(x&Q)x^=mod;}mul[(a<<n)|b]=z;
  }
  for(int a=1;a<Q;a++){for(int b=1;b<Q;b++)if(M(a,b)==1){inv[a]=b;break;}assert(inv[a]);}
  for(int z=1;z<Q*Q;z++)slope[z]=(z&(Q-1))?M(z>>n,inv[z&(Q-1)]):Q;
 }
 int M(int a,int b)const{return mul[(a<<n)|b];}
 int canon2(int b)const{return min({b,b^1,int(inv[b]),int(inv[b^1]),M(b,inv[b^1]),M(b^1,inv[b])});}
};
struct Candidate {int rep=0;uint32_t mask=0;array<uint16_t,24> key{};};
int main(int argc,char**argv){
 assert(argc>=2);const int n=stoi(argv[1]);const int modulus=n==8?0x11b:n==9?0x211:n==10?0x409:n==11?0x805:0;assert(modulus);
 const double budget=argc>2?stod(argv[2]):30;
 auto start=chrono::steady_clock::now();
 Field F(n,modulus);const int Q=F.Q;set<array<int,8>> As;set<int> Bs;
 for(int a=2;a<Q;a++)Bs.insert(F.canon2(a));
 for(int a=2;a<Q;a++)for(int b=2;b<Q;b++){
  if(b==a||b==(a^1))continue;
  array<int,8> A={0,1,a,a^1,b,b^1,a^b,a^b^1},best;best.fill(Q);
  for(int z:A)if(z){array<int,8>C;for(int i=0;i<8;i++)C[i]=F.M(A[i],F.inv[z]);sort(C.begin(),C.end());best=min(best,C);}
  As.insert(best);
 }
 const int delta3=(n%3==0),delta2=(n%2==0);
 const long long expectA=((1LL*(Q-2)*(Q-4)/24)+6*delta3)/7,expectB=(Q-2-2*delta2)/6+delta2;
 assert(int64_t(As.size())==expectA&&int64_t(Bs.size())==expectB);
 cout<<"degree="<<n<<" field="<<Q<<" modulus="<<modulus<<" all_nonzero_inverses=checked A_scalar_classes="<<As.size()<<" B_scalar_classes="<<Bs.size()<<"\n";
 vector<pair<array<int,8>,int>> Awork;
 set<array<int,8>> frobSeen;
 for(const auto&A:As){
  if(n!=11){Awork.push_back({A,1});continue;}
  if(frobSeen.count(A))continue;
  array<int,8> cur=A;int length=0;
  do{frobSeen.insert(cur);++length;array<int,8> sq,best;best.fill(Q);for(int i=0;i<8;i++)sq[i]=F.M(cur[i],cur[i]);
   for(int z:sq)if(z){array<int,8>C;for(int i=0;i<8;i++)C[i]=F.M(sq[i],F.inv[z]);sort(C.begin(),C.end());best=min(best,C);}cur=best;
  }while(cur!=A);
  assert(n%length==0);Awork.push_back({A,length});
 }
 if(n==11)assert(frobSeen==As);
 cout<<"A_Frobenius_representatives="<<Awork.size()<<"\n";
 long long cores=0,weightedCores=0,raw1=0,good1=0,raw2=0,good2=0,third=0,valid=0,skippedCubic=0;
 array<long long,4> byR{};bool complete=true;
 for(const auto&work:Awork){
  const auto&A=work.first;int orbit=work.second;
  bool cubic=true;for(int a:A){int a2=F.M(a,a),a4=F.M(a2,a2);if(F.M(a4,a4)!=a)cubic=false;}
  if(cubic){assert(delta3);skippedCubic+=orbit*Bs.size();continue;}
  for(int b:Bs){
   if(chrono::duration<double>(chrono::steady_clock::now()-start).count()>budget){complete=false;goto done;}
   ++cores;weightedCores+=orbit;array<int,4>B={0,1,b,b^1};vector<int>S;for(int x:A)for(int y:B)S.push_back(x|(y<<n));
   vector<int> base(Q+1),idx(Q+1,-1);for(int z:S)if(z)++base[F.slope[z]];
   vector<int> singles;int heavy=0;
   for(int z:S)if(z&&base[F.slope[z]]==1){idx[F.slope[z]]=int(singles.size());singles.push_back(z);}
   for(int n:base){assert(n==0||n==1||n==3||n==7);heavy+=(n==3);}
   assert(base[0]==7&&base[Q]==3);
   int r=0;while((1<<r)<heavy)++r;assert((1<<r)==heavy&&r<=2);++byR[r];
   int repair=8-heavy,newcount=32-2*repair;assert(int(singles.size())==3*repair&&newcount<=24);
   // A reduced binary basis for S, also used to choose canonical cosets.
   vector<int> piv(2*n);vector<int> basis;
   for(int z:S){int t=z;for(int bit=2*n-1;bit>=0;--bit)if(t&(1<<bit)){if(piv[bit])t^=piv[bit];else{piv[bit]=t;basis.push_back(t);break;}}}
   assert(basis.size()==5);
   auto reduce=[&](int z){for(int bit=2*n-1;bit>=0;--bit)if((z&(1<<bit))&&piv[bit])z^=piv[bit];return z;};
   auto paircosets=[&](int p,int q,vector<int>&out){
    int px=p&(Q-1),py=p>>n,qx=q&(Q-1),qy=q>>n,det=F.M(px,qy)^F.M(py,qx);assert(det);
    vector<int> span={0};
    for(int z:basis){int alpha=F.M(F.M(z&(Q-1),qy)^F.M(z>>n,qx),F.inv[det]);int v=reduce(F.M(alpha,px)|(F.M(alpha,py)<<n));
     if(find(span.begin(),span.end(),v)==span.end()){int n=span.size();for(int k=0;k<n;k++)span.push_back(span[k]^v);}
    }
    assert(span.size()==8);for(int v:span)if(v)out.push_back(v);
   };
   auto eval=[&](int c,Candidate&ans){
    if(!c)return false;
    ans.rep=c;ans.mask=0;ans.key.fill(65535);int nn=0,old=0;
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
     vector<int> full=base;for(int coset:{c,d,c^d})for(int z:S)++full[F.slope[coset^z]];
     int n2=0,n3=0;for(int n:full){assert(n==0||n==3||n==7);n2+=(n==3);n3+=(n==7);}assert(n2==40&&n3==1);
     ++valid;cout<<"WITNESS A=";for(int a:A)cout<<a<<',';cout<<" b="<<b<<" c="<<c<<" d="<<d<<"\n";
    }
   }
  }
 }
 done:
 cout<<"complete="<<complete<<" cores="<<cores<<" weighted_cores="<<weightedCores<<" expected_weighted="<<(expectA-delta3)*expectB<<" analytically_excluded_cubic_cores="<<skippedCubic<<" r0="<<byR[0]<<" r1="<<byR[1]<<" r2="<<byR[2]
     <<" first_cosets="<<raw1<<" admissible_first="<<good1<<" second_cosets="<<raw2<<" compatible_second="<<good2<<" third_checks="<<third<<" valid_extensions="<<valid
     <<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 if(!complete)cout<<"INCOMPLETE: no exhaustive exclusion claimed.\n";
 if(complete)assert(weightedCores==(expectA-delta3)*expectB&&skippedCubic==delta3*expectB);
 return complete?(valid?2:0):3;
}
