#define main coverage_main
#include "general_cubic_coverage.cpp"
#undef main
#include <set>
// Independent primitive-element walk; coefficients via multiplication matrix,
// no projective normalization, no CRT cover search.
using Key=pair<int,int>;
struct Missing{int c,R;vector<int> shifts;};
int main(){
 const vector<int> qs{2,4,5,8,9,13,16,17,25,29,32,37,41,49,53,61,64,73,81,89,97,101,109,113,121};
 vector<pair<int,vector<Missing>>> expected{
 {4,{{0,1,{0}},{4,1,{0}}}},
 {5,{{3,2,{0}},{5,2,{0}},{6,2,{0}}}},
 {9,{{2,2,{1}},{9,2,{1}}}},
 {13,{{2,2,{1}},{4,2,{1}},{6,2,{0}},{13,2,{1}}}},
 {16,{{6,5,{0,1,2,3,4}},{7,5,{0,1,2,3,4}}}},
 {25,{{3,2,{1}},{25,2,{1}},{26,2,{0}}}},
 {37,{{18,2,{0}},{21,2,{1}},{35,2,{1}},{36,2,{0}}}},
 {53,{{54,26,{10}}}},
 {61,{{31,10,{3}},{62,10,{8}}}},
 {121,{{10,10,{1}}}}
 };
 u64 checked=0;int exceptional_pairs=0;
 for(int q:qs){int p=factors(q)[0];Field F(p,q);Cubic G=primitive_cubic(F);u64 Q=(u64)q*q+q+1,M=Q*(q-1);V hvec=G.pow({0,1,0},Q);int h=hvec[0];assert(hvec[1]==0&&hvec[2]==0);
 vector<vector<bool>> have(q,vector<bool>(q,false));V x{1,0,0};
 for(u64 j=1;j<M;j++){
  x=G.mul(x,{0,1,0});if(gcd(j,M)!=1)continue;
  V v[3]{x,G.mul(x,{0,1,0}),G.mul(x,{0,0,1})};
  int a=F.neg(F.add(F.add(v[0][0],v[1][1]),v[2][2]));
  int b=0;for(int i=0;i<3;i++)for(int k=i+1;k<3;k++)b=F.add(b,F.sub(F.mul(v[i][i],v[k][k]),F.mul(v[i][k],v[k][i])));
  have[a][b]=true;checked++;
 }
 auto it=find_if(expected.begin(),expected.end(),[&](const auto&z){return z.first==q;});vector<Missing> bad=it==expected.end()?vector<Missing>{}:it->second;
 vector<int> lgh(q,-1);int w=1;for(int i=0;i<q-1;i++){lgh[w]=i;w=F.mul(w,h);}assert(w==1);
 int count=0;
 for(int a=0;a<q;a++)for(int b=0;b<q;b++){
  bool structural=true;
  if(p==3){if(!a){structural=b&&lgh[F.neg(b)]%2==0;}else{int aa=F.mul(a,a);if(!b||b==aa)structural=lgh[a]%2==1;}}
  else{int d=F.sub(F.mul(a,a),F.mul(3%p,b));if(!d)structural=a&&q%3==1;}
  bool extra=false;
  if(structural){int k,s;if(a){k=F.ratio(b,a);s=lgh[a];}else{k=q+(p==2?0:lgh[b]%2);s=p==2?modint((long long)lgh[b]*(q/2),q-1):(lgh[b]-(k-q))/2;}
    for(auto &m:bad)if(m.c==k&&find(m.shifts.begin(),m.shifts.end(),s%m.R)!=m.shifts.end())extra=true;}
  if(have[a][b]!=(structural&&!extra)){cerr<<"mismatch "<<q<<" "<<a<<" "<<b<<" have "<<have[a][b]<<" structural "<<structural<<" extra "<<extra<<"\n";return 1;}if(extra)count++;
 }
 exceptional_pairs+=count;cout<<"q="<<q<<" exceptions="<<count<<" h="<<h<<" modulus=";for(int c:F.md)cout<<c<<",";cout<<"\n";
 }
 cerr<<"PASS independent enumeration: "<<qs.size()<<" fields, "<<checked<<" primitive elements, "<<exceptional_pairs<<" extra coefficient pairs\n";
}
