// Exact rank-four normalized first-z certificate. Extends Agent44's SymCheck.
#define main tangent_agent44_original_main
#include "ramanujan-affine-tangent-agent44.cpp"
#undef main
using PV=vector<P>;
PV tangent8(const PV& d){PV g;for(auto&p:d)g.push_back(p.band(3,1));return g;}
void add8(PV&a,const PV&b,int c=1){assert(a.size()==b.size());for(int j=0;j<(int)a.size();j++)a[j]+=P(c)*b[j];}
bool negative8(const PV&v){return symsigns(v).second!=0;}
int main(){
 const int m=3,K=20,J=3,p=K+m,b=labels(m,K,J).size()-1,e=b-1,v=e-1,w=e-3,u=e-5;
 c=P(1);M=4;
 const long long expectCases[]={1,28,378,3276,20475},expectBad[]={0,0,1,20,190},expectDonors[]={0,0,2,41,400},expectPayments[]={0,0,0,1,19};
 long long total=0,allbad=0,allpayments=0;
 for(int k=0;k<=4;k++){
  SymCheck chk(m,K,false,k,J);Id I;set<Id> bad,used;long long cases=0;PV initial(1<<chk.r);initial[0]=P(1);
  auto rec=[&](auto&&self,int first,const PV&a)->void{
   int rem=k-I.size();
   if(!rem){auto d=chk.det_wedge(a);for(auto&p:d)assert(!signs(p.band(3,0)).second);cases++;if(negative8(d))bad.insert(I);return;}
   for(int i=first;i<=(int)chk.L.size()-rem;i++){I.push_back(i);auto b=chk.wedge(a,i);self(self,i+1,b);I.pop_back();}
  };rec(rec,0,initial);
  map<Id,PV> groups;
  for(auto&I:bad){
   assert(has(I,b)&&has(I,b+1)&&!has(I,e));
   auto g=tangent8(chk.det(I));
   auto donor=[&](Id D,int factor){assert(!bad.count(D)&&used.insert(D).second);auto d=chk.det(D);for(auto&p:d)assert(p.band(3,0).empty());assert(!negative8(d));add8(g,tangent8(d),factor);};
   donor(replaceid(I,b,e),1);donor(replaceid(I,b+1,e),p+2);
   if(has(I,v)){assert(!has(I,e-2));donor(replaceid(I,v,e-2),1);if(has(I,w)){assert(!has(I,e-4));donor(replaceid(I,w,e-4),1);}}
   groups[I]=move(g);
  }
  map<Id,int> spend;long long payments=0;
  for(auto&[I,g]:groups){
   if(!negative8(g))continue;
   assert(has(I,v));Id W;int factor=p-2;
   if(has(I,w)){assert(k==4&&I==Id({w,v,b,b+1}));W=replaceid(replaceid(I,w,u),v,w);factor*=p-4;}
   else {for(int j:I)if(j!=v&&j!=b&&j!=b+1)assert(j<=e-4);W=replaceid(I,v,w);}
   assert(groups.count(W)&&!negative8(groups.at(W)));assert(++spend[W]<=2);
   PV check=g;for(auto&p:check)for(auto&[e,a]:p.t)a*=2;
   add8(check,groups.at(W),factor);assert(!negative8(check));payments++;
  }
  assert(cases==expectCases[k]&&bad.size()==expectBad[k]&&used.size()==expectDonors[k]&&payments==expectPayments[k]);
  cout<<"PASS k="<<k<<" subsets="<<cases<<" signed="<<bad.size()<<" distinct-donors="<<used.size()<<" residual-payments="<<payments<<'\n';
  total+=cases;allbad+=bad.size();allpayments+=payments;
 }
 cout<<"ALL PASS "<<total<<" subsets, "<<allbad<<" signed, "<<allpayments<<" residual payments\n";
}
