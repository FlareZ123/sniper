// Exact normalized order-six certificate, extending the original corner checker.
// g++ -O3 -std=c++20 ramanujan-affine-rank6-normalized-agent51.cpp -o rank6norm
#define main rank6_corner_program_main
#include "ramanujan-affine-rank6-corner-agent51.cpp"
#undef main
#include <set>
#include <memory>
using Id=vector<int>;
const set<Id> basebad={{0},{1},{1,2},{0,11},{1,11}};
const set<Id> finalbad={{0},{1},{1,2}};
// One additional recurrence stage, including the delta at time n=0.
void extra(Check& chk){
 if(chk.m!=5||chk.cor||chk.K<7||!chk.lodets.empty())throw 1;
 for(int i=1;i<=chk.K-chk.m;i++)for(int r=0;r<=chk.m;r++)
  chk.L[i][r]+=(P(i)+c)*chk.L[i-1][r];
}
void check_single_band(const P&d){
 for(int i=0;i<=d.deg(0);i++)if(i!=d.deg(0)-1&&signs(d.band(0,i)).second)
  throw runtime_error("extra signed band");
}
void norm_base(int k){
 if(k<1||k>6)throw 2;
 Check chk(5,11,false,k);extra(chk);
 vector<Id> all;Id v;combos(11,k,0,v,all);long long np=0,nn=0;set<Id> bad,expect;
 for(auto&ids:basebad)if((int)ids.size()==k)expect.insert(ids);
 for(auto&ids:all){P d=chk.det(ids);auto [pos,neg]=signs(d);np+=pos;nn+=neg;if(!pos)throw 3;
  if(neg){bad.insert(ids);check_single_band(d);}
 }
 const long long expectpos[]={0,319533,10914460,32930480,25564935,8263512,1668786};
 const long long expectneg[]={0,21,800,0,0,0,0};
 if(bad!=expect||np!=expectpos[k]||nn!=expectneg[k])throw runtime_error("base census mismatch");
 cout<<"BASE k="<<k<<" cases="<<all.size()<<" positive="<<np<<" negative="<<nn<<'\n'<<flush;
}
// All new low subsets that could inherit an old signed pattern under
// L_i(new)=L_i(old)+w_i L_(i-1)(old) for K-4<=i<=K+1.
set<Id> next_candidates(const set<Id>&old,int K){
 set<Id> cand;
 for(auto&bad:old)for(int tail=0;tail<=1;tail++){
  Id v=bad;if(tail)v.push_back(K+1);
  for(int msk=0;msk<(1<<(int)v.size());msk++){
   Id w=v;bool ok=true;
   for(int i=0;i<(int)v.size();i++)if(msk>>i&1){w[i]++;if(w[i]<K-4||w[i]>K+1)ok=false;}
   for(int i=1;i<(int)w.size();i++)if(w[i-1]>=w[i])ok=false;
   if(ok)cand.insert(w);
  }
 }
 return cand;
}
void norm_widen(){
 set<Id> bad=basebad;long long np=0,ncase=0;
 for(int K=12;K<=30;K++){
  auto cand=next_candidates(bad,K-1);set<Id> next;
  map<int,unique_ptr<Check>> chks;
  long long kp=0;
  for(auto&ids:cand){
   int k=ids.size();if(!chks[k]){chks[k]=make_unique<Check>(5,K,false,k);extra(*chks[k]);}
   P d=chks[k]->det(ids);auto [pos,neg]=signs(d);kp+=pos;
   if(!pos)throw 4;
   if(neg){next.insert(ids);check_single_band(d);}
  }
  np+=kp;ncase+=cand.size();
  cout<<"K="<<K<<" checked="<<cand.size()<<" positive="<<kp<<" bad=";
  for(auto&ids:next){cout<<'[';printids(ids);cout<<']';}cout<<'\n'<<flush;
  bad=move(next);
 }
 if(bad!=finalbad)throw runtime_error("final exceptional set");
 cout<<"WIDEN COMPLETE "<<ncase<<" cases "<<np<<" positive\n"<<flush;
}
P lead(const Id& ids,const vector<P>&qs){
 P a=c*(c+P(1));if(ids==Id{0})return a;
 a=a*(P(2)*c+P(3));if(ids==Id{1})return a;
 if(ids!=Id{1,2})throw 5;
 for(auto&qi:qs)a=a*(qi-P(7));return a;
}
void norm_pay(){
 constexpr int K=30,p=35;long long np=0;
 for(auto&ids:finalbad){
  int k=ids.size(),deg=k==1?28:25;Check chk(5,K,false,k);extra(chk);
  P d=chk.det(ids),a=lead(ids,chk.qs),b=d.band(0,deg-1);
  if(d.deg(0)!=deg||!(d.band(0,deg)==a))throw runtime_error("leading identity");
  if(ids==Id{0}&&!(b==-P(4)*c*(c+P(1))*(P(2)*c+P(3))))throw 6;
  if(ids==Id{1}&&!(b==-P(4)*c*(c+P(1))*(P(5)*c*c+P(17)*c+P(15))))throw 7;
  auto qs=chk.qs;qs[0]-=P(1);P pay=b+(chk.qs[0]+c)*lead(ids,qs);
  auto [pos,neg]=signs(pay);if(neg||!pos)throw runtime_error("predecessor payment inequality");np+=pos;
  Check donor(5,K,false,k+1);extra(donor);Id I=ids;I.push_back(K);P d2=donor.det(I),V(1);for(auto&qi:donor.qs)V=V*(qi-P(p));
  vector<P> nodes={P(p)};nodes.insert(nodes.end(),donor.qs.begin(),donor.qs.end());
  P dlead=V*lead(ids,nodes);if(d2.deg(0)!=deg+p-10||!(d2.band(0,deg+p-10)==dlead))throw runtime_error("boundary donor leading identity");
  cout<<"PAY ";printids(ids);cout<<" positive="<<pos<<" donor-degree="<<d2.deg(0)<<'\n'<<flush;
 }
 cout<<"PAY COMPLETE "<<np<<" nonnegative-payment positive integer coefficients, 3 exact boundary donor identities\n";
}
int main(int argc,char**argv){
 if(argc==1){for(int k=1;k<=6;k++)norm_base(k);norm_widen();norm_pay();return 0;}
 if(string(argv[1])=="base"&&argc==3){norm_base(stoi(argv[2]));return 0;}
 if(string(argv[1])=="widen"){norm_widen();return 0;}
 if(string(argv[1])=="pay"){norm_pay();return 0;}
 return 1;
}
