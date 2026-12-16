// General width/sign propagation and payment test at rank seven.
#define main rank6_corner_program_main
#include "ramanujan-affine-rank6-corner-agent51.cpp"
#undef main
#include <set>
#include <memory>
using Id=vector<int>;
using Bad=map<Id,vector<int>>; // low set -> negative x-degree deficits
struct RCheck {
 int m,K,k,r,h;bool cor; vector<vector<P>> L,H; vector<P> qs; map<pair<int,int>,P> comps;map<pair<int,int>,P> hidets;map<pair<int,vector<int>>,P> lodets;vector<pair<int,P>> parts;
 RCheck(int m_,int K_,bool c_,int k_,int J=0,int shiftFirst=0,bool fixedFirst=false):m(m_),K(K_),k(k_),r(m_+!c_),h(r-k_),cor(c_),L(basis(m,K,cor)){
  for(int j=0;j<J;j++)for(int i=j+1;i<=K-m-j;i++)for(int rr=0;rr<=m;rr++)L[i][rr]+=(P(i-j)+c)*L[i-1][rr];
  P tmp(m+K+1);for(int j=0;j<h;j++){
   if(fixedFirst&&j==0){qs.push_back(P(m+K));continue;}
   int jj=j-int(fixedFirst);tmp+=P::var(2+jj);qs.push_back(tmp+P(jj+(j==0?shiftFirst:0)));
  }
  auto hp=high(m,cor);for(int j=0;j<h;j++){vector<P> col;for(auto&p:hp){P t;for(auto&[e,a]:p.t){int d=(e>>16)&255;if(d>=j)t+=P::mon(e&~(E(255)<<16),a)*complete(j,d-j);}col.push_back(move(t));}H.push_back(move(col));}
  for(int s=0;s<(1<<r);s++)if(popcount((unsigned)s)==k){auto rows=bits(s);int sum=0;for(int i:rows)sum+=i;P p=hidet(((1<<r)-1)^s,0);if((sum-k*(k-1)/2)&1)p=-p;if(!p.empty())parts.emplace_back(s,move(p));}
 }
 P complete(int j,int d){if(!d)return P(1);if(j<0)return P();auto key=make_pair(j,d);auto it=comps.find(key);if(it!=comps.end())return it->second;return comps[key]=complete(j-1,d)+qs[j]*complete(j,d-1);}
 P hidet(int mask,int j){if(!mask)return P(1);auto key=make_pair(mask,j);auto it=hidets.find(key);if(it!=hidets.end())return it->second;P d;int n=0;for(int i:bits(mask)){auto p=H[j][i]*hidet(mask^(1<<i),j+1);if(n++&1)d-=p;else d+=p;}return hidets[key]=move(d);}
 P lodet(int mask,vector<int> cols){if(!mask)return P(1);auto key=make_pair(mask,cols);auto it=lodets.find(key);if(it!=lodets.end())return it->second;int j=cols.front();cols.erase(cols.begin());P d;int n=0;for(int i:bits(mask)){auto p=L[j][i]*lodet(mask^(1<<i),cols);if(n++&1)d-=p;else d+=p;}return lodets[key]=move(d);}
 P det(vector<int> ids){P d;for(auto&[mask,p]:parts)d+=lodet(mask,ids)*p;return d;}
};

void printbad(const Bad&bad){for(auto&[I,ds]:bad){cout<<'[';printids(I);cout<<':';printids(ds);cout<<']';}}
vector<int> deficits(const P&d){vector<int> v;for(int i=0;i<=d.deg(0);i++)if(signs(d.band(0,d.deg(0)-i)).second)v.push_back(i);return v;}
Bad test_base(bool cor,int K,int J,int k,bool print=true){
 RCheck chk(6,K,cor,k,J);vector<Id> all;Id v;combos(K,k,0,v,all);long long np=0,nn=0;Bad bad;
 for(auto&ids:all){P d=chk.det(ids);auto [pos,neg]=signs(d);np+=pos;nn+=neg;if(!pos)throw 1;
  if(neg){bad[ids]=deficits(d);if(print){cout<<"BAD ";printids(ids);cout<<" deficits ";printids(bad[ids]);cout<<" degree="<<d.deg(0)<<'\n'<<flush;}}
 }
 cout<<"BASE "<<cor<<" K="<<K<<" J="<<J<<" k="<<k<<" cases="<<all.size()<<" positive="<<np<<" negative="<<nn<<" bad="<<bad.size()<<'\n'<<flush;
 return bad;
}
set<Id> next_candidates(const Bad&old,int K,int J){
 set<Id> cand;
 for(auto&[bad,ds]:old)for(int tail=0;tail<=1;tail++){
  Id v=bad;if(tail)v.push_back(K+1);
  for(int msk=0;msk<(1<<(int)v.size());msk++){
   Id w=v;bool ok=true;
   for(int i=0;i<(int)v.size();i++)if(msk>>i&1){w[i]++;if(w[i]<K-6-J+2||w[i]>K+1)ok=false;}
   for(int i=1;i<(int)w.size();i++)if(w[i-1]>=w[i])ok=false;
   if(ok)cand.insert(w);
  }
 }
 return cand;
}
Bad cbad={{{},{1,3}},{{0},{1}},{{9},{3}},{{0,1},{1}},{{0,8},{1}},{{0,9},{1}}};
Bad nbad={{{0},{1,3}},{{1},{1}},{{2},{1}},{{0,1},{4}},{{0,12},{1,3}},{{1,2},{1}},{{1,11},{1}},{{1,12},{1}},{{2,3},{1}},{{2,11},{1}},{{2,12},{1}}};
Bad test_widen(bool cor,int end){
 int K0=cor?9:12,J=cor?0:2,r=cor?6:7;Bad bad=cor?cbad:nbad;long long np=0,ncase=0;
 for(int K=K0+1;K<=end;K++){
  auto cand=next_candidates(bad,K-1,J);Bad next;map<int,unique_ptr<RCheck>> chks;long long kp=0;
  for(auto&ids:cand){
   int k=ids.size();if(k>r)continue;if(!chks[k])chks[k]=make_unique<RCheck>(6,K,cor,k,J);
   P d=chks[k]->det(ids);auto [pos,neg]=signs(d);kp+=pos;if(!pos)throw 2;
   if(neg)next[ids]=deficits(d);
  }
  np+=kp;ncase+=cand.size();cout<<"WIDEN "<<cor<<" K="<<K<<" checked="<<cand.size()<<" positive="<<kp<<" bad=";printbad(next);cout<<'\n'<<flush;
  bad=move(next);
 }
 cout<<"WIDEN COMPLETE "<<ncase<<" cases "<<np<<" positive\n"<<flush;return bad;
}
Bad cfinal={{{},{1,3}},{{0},{1}},{{0,1},{1}}};
Bad nfinal={{{0},{1,3}},{{1},{1}},{{2},{1}},{{0,1},{4}},{{1,2},{1}},{{2,3},{1}}};
void test_pay(bool cor,int K){
 int J=cor?0:2,p=K+6;Bad bad=cor?cfinal:nfinal;
 for(auto&[I,ds]:bad){
  int k=I.size();RCheck chk(6,K,cor,k,J),prev(6,K,cor,k,J,-1),fixed(6,K,cor,k,J,0,true),boundary(6,K,cor,k+1,J);
  P d=chk.det(I),dprev=prev.det(I),dfix=fixed.det(I);Id I2=I;I2.push_back(K);P db=boundary.det(I2),V(1);for(auto&qi:boundary.qs)V=V*(qi-P(p));
  int degree=d.deg(0);cout<<"PAY ";printids(I);cout<<" degree="<<degree<<" boundary degree="<<db.deg(0)<<'\n'<<flush;
  for(int f:ds){
   P b=d.band(0,degree-f),a=dprev.band(0,degree-f+1);
   P pay=b+(chk.qs[0]+c)*a;
   P bdon=db.band(0,degree-f+1+p-12)-V*dfix.band(0,degree-f+1);
   auto sa=signs(a),sp=signs(pay),sb=signs(bdon);
   if(sa.second||sp.second||sb.second||!sa.first||!sp.first)throw runtime_error("payment or boundary inequality");
   cout<<" deficit="<<f<<" prev="<<sa.first<<","<<sa.second<<" pay="<<sp.first<<","<<sp.second<<" boundary="<<sb.first<<","<<sb.second<<'\n'<<flush;
  }
 }
}

void base_cert(bool cor,int k){
 int K=cor?9:12,J=cor?0:2;
 if(k<(cor?0:1)||k>(cor?6:7))throw 3;
 Bad expect;for(auto&[I,ds]:(cor?cbad:nbad))if((int)I.size()==k)expect[I]=ds;
 if(test_base(cor,K,J,k,false)!=expect)throw runtime_error("base signed-pattern mismatch");
}
void widen_cert(bool cor){
 if(test_widen(cor,cor?40:42)!=(cor?cfinal:nfinal))throw runtime_error("final exceptional set mismatch");
}
int main(int argc,char**argv){
 c=P(1);
 if(argc==1){for(int k=0;k<=6;k++)base_cert(true,k);for(int k=1;k<=7;k++)base_cert(false,k);widen_cert(true);widen_cert(false);test_pay(true,40);test_pay(false,42);cout<<"PASS rank seven, c=1\n";return 0;}
 if(argc<3)return 1;string mode=argv[1];bool cor=string(argv[2])=="corner";
 if(mode=="base"&&argc==4){base_cert(cor,stoi(argv[3]));return 0;}
 if(mode=="widen"){widen_cert(cor);return 0;}
 if(mode=="pay"){test_pay(cor,cor?40:42);return 0;}
 return 1;
}
