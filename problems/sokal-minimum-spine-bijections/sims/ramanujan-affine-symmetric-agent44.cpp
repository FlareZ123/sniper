// Exact Schur-to-monomial symmetric compression of high-node quotients.
#include "ramanujan-affine-symmetric-agent44.hpp"
#include <numeric>
int isum(const Id&v){return accumulate(v.begin(),v.end(),0);}
using KKey=pair<Id,Id>;
map<KKey,Z> kc;
Z kostka(const Id&lambda,const Id&mu){
 if(lambda.size()!=mu.size()||isum(lambda)!=isum(mu))throw 20;
 if(lambda.empty())return Z(1);
 if(lambda.size()==1)return Z(lambda[0]==mu[0]);
 KKey key{lambda,mu};auto it=kc.find(key);if(it!=kc.end())return it->second;
 int s=0;for(size_t i=0;i<lambda.size();i++){s+=lambda[i]-mu[i];if(s<0)return kc[key]=0;}
 Id nu(lambda.size()-1),sub(mu.begin(),mu.end()-1);int target=isum(sub);Z v=0;
 auto rec=[&](auto&&self,int i,int sum)->void{
  if(i==(int)nu.size()){if(sum==target)v+=kostka(nu,sub);return;}
  int lo=lambda[i+1],hi=lambda[i];int mn=0,mx=0;for(int j=i+1;j<(int)nu.size();j++){mn+=lambda[j+1];mx+=lambda[j];}
  lo=max(lo,target-sum-mx);hi=min(hi,target-sum-mn);
  for(int n=lo;n<=hi;n++){nu[i]=n;self(self,i+1,sum+n);}
 };
 rec(rec,0,0);return kc[key]=v;
}
struct SymCheck{
 int m,K,J,k,r,h;bool cor;vector<vector<P>> L,H;vector<Id> powers,partitions;vector<vector<pair<int,Z>>> to_mono;
 map<pair<int,Id>,P> hidets,lodets;
 vector<vector<pair<int,P>>> parts;
 SymCheck(int m_,int K_,bool cor_,int k_,int J_):m(m_),K(K_),J(J_),k(k_),r(m_+!cor_),h(r-k_),cor(cor_),L(basis(m,K,cor)){
  if(cor&&J)throw 21;
  for(int j=0;j<J;j++)for(int i=j+1;i<=K-m-j;i++)for(int rr=0;rr<=m;rr++)L[i][rr]+=(P(i-j)+c)*L[i-1][rr];
  // H[d] = coefficient of u^d in high polynomial C(m+K+1+u).
  auto hp=high(m,cor);H.assign(m+1,vector<P>(r));int b=m+K+1;
  vector<vector<Z>> bin(m+1);for(int i=0;i<=m;i++){bin[i].resize(i+1);bin[i][0]=bin[i][i]=1;for(int j=1;j<i;j++)bin[i][j]=bin[i-1][j-1]+bin[i-1][j];}
  vector<Z> bp(m+1,1);for(int i=1;i<=m;i++)bp[i]=bp[i-1]*b;
  for(int i=0;i<r;i++)for(auto&[e,a]:hp[i].t){int d=(e>>32)&65535;E ee=e&~(E(65535)<<32);if(d>m)throw 22;for(int j=0;j<=d;j++)H[j][i].add(ee,a*bin[d][j]*bp[d-j]);}
  Id v;combos(m,h,0,v,powers);for(auto&D:powers){Id lam;for(int i=h-1;i>=0;i--)lam.push_back(D[i]-i);partitions.push_back(lam);}
  to_mono.resize(powers.size());
  for(int i=0;i<(int)powers.size();i++)for(int j=0;j<(int)powers.size();j++)if(isum(partitions[i])==isum(partitions[j])){Z a=kostka(partitions[i],partitions[j]);if(a!=0)to_mono[i].emplace_back(j,a);}
  parts.resize(powers.size());
  for(int mask=0;mask<(1<<r);mask++)if(popcount((unsigned)mask)==k){int sum=isum(bits(mask));for(int i=0;i<(int)powers.size();i++){P p=hidet(((1<<r)-1)^mask,powers[i]);if((sum-k*(k-1)/2)&1)p=-p;if(!p.empty())parts[i].emplace_back(mask,move(p));}}
 }
 P detsub(int mask,Id cols,const vector<vector<P>>&M,map<pair<int,Id>,P>&cache){if(!mask)return P(1);auto key=make_pair(mask,cols);auto it=cache.find(key);if(it!=cache.end())return it->second;int j=cols.front();cols.erase(cols.begin());P d;int n=0;for(int i:bits(mask)){if(!M[j][i].empty()){auto p=M[j][i]*detsub(mask^(1<<i),cols,M,cache);if(n&1)d-=p;else d+=p;}n++;}return cache[key]=move(d);}
 P hidet(int mask,const Id&cols){return detsub(mask,cols,H,hidets);}
 P lodet(int mask,const Id&cols){return detsub(mask,cols,L,lodets);}
 vector<P> det_wedge(const vector<P>&w){vector<P> out(powers.size());for(int i=0;i<(int)powers.size();i++){P d;for(auto&[mask,p]:parts[i])d+=w[mask]*p;if(d.empty())continue;for(auto&[j,a]:to_mono[i]){if(a==1)out[j]+=d;else for(auto&[e,v]:d.t)out[j].add(e,a*v);}}return out;}
 vector<P> wedge(const vector<P>&w,int col){vector<P> v(1<<r);for(int mask=0;mask<(1<<r);mask++){if(w[mask].empty())continue;for(int i=0;i<r;i++){if((mask>>i)&1||L[col][i].empty())continue;P p=w[mask]*L[col][i];if(popcount((unsigned)mask>>(i+1))&1)v[mask|(1<<i)]-=p;else v[mask|(1<<i)]+=p;}}return v;}
 vector<P> det(const Id&ids){vector<P> w(1<<r);w[0]=P(1);for(int i:ids)w=wedge(w,i);return det_wedge(w);}
};
pair<long long,long long> symsigns(const vector<P>&v){long long pos=0,neg=0;for(auto&p:v){auto[a,b]=signs(p);pos+=a;neg+=b;}return {pos,neg};}
vector<int> symdeficits(const vector<P>&v){int d=-1;for(auto&p:v)d=max(d,p.deg(0));set<int> out;for(auto&p:v)for(int e=0;e<=p.deg(0);e++)if(signs(p.band(0,e)).second)out.insert(d-e);return vector<int>(out.begin(),out.end());}
Bad symbase(int m,bool cor,int K,int J,int k){SymCheck chk(m,K,cor,k,J);Id I;long long np=0,nn=0,ncase=0;Bad bad;vector<P>w(1<<chk.r);w[0]=P(1);
 auto rec=[&](auto&&self,int first,const vector<P>&a)->void{int rem=k-I.size();if(!rem){auto d=chk.det_wedge(a);auto[pos,neg]=symsigns(d);np+=pos;nn+=neg;ncase++;if(!pos)throw 23;if(neg){bad[I]=symdeficits(d);cout<<"BAD ";printids(I);cout<<" deficits ";printids(bad[I]);cout<<'\n'<<flush;}return;}for(int i=first;i<=K-rem+1;i++){I.push_back(i);auto b=chk.wedge(a,i);self(self,i+1,b);I.pop_back();}};rec(rec,0,w);
 cout<<"SYMBASE "<<cor<<" K="<<K<<" J="<<J<<" k="<<k<<" cases="<<ncase<<" positive="<<np<<" negative="<<nn<<" bad="<<bad.size()<<'\n'<<flush;return bad;}

Bad symwiden(int m,bool cor,int K,int J,Bad bad){auto cand=next_candidates(bad,K-1,m,J);Bad next;map<int,unique_ptr<SymCheck>> chks;long long np=0,nn=0;for(auto&I:cand){int k=I.size();if(k>m+!cor)continue;if(!chks[k])chks[k]=make_unique<SymCheck>(m,K,cor,k,J);auto d=chks[k]->det(I);auto[pos,neg]=symsigns(d);np+=pos;nn+=neg;if(!pos)throw 24;if(neg)next[I]=symdeficits(d);}cout<<"SYMWIDEN "<<cor<<" K="<<K<<" checked="<<cand.size()<<" positive="<<np<<" negative="<<nn<<" bad=";for(auto&[I,ds]:next){cout<<'[';printids(I);cout<<':';printids(ds);cout<<']';}cout<<'\n'<<flush;return next;}

// Sparse candidate propagation through one extra recurrence stage.
set<Id> extra_candidates(const Bad&old,int K,int m,int J){int U=K-m-J;set<Id> out;for(auto&[I,ds]:old){Id w=I;auto rec=[&](auto&&self,int t)->void{if(t==(int)I.size()){out.insert(w);return;}int a=I[t];if(a<J||a>U){w[t]=a;self(self,t+1);return;}int b=U;if(t+1<(int)I.size()&&I[t+1]<=U)b=I[t+1]-1;for(int z=a;z<=b;z++){w[t]=z;self(self,t+1);}};rec(rec,0);}return out;}
Bad symextra(int m,int K,int J,Bad bad){auto cand=extra_candidates(bad,K,m,J);Bad next;map<int,unique_ptr<SymCheck>> chks;long long np=0,nn=0;for(auto&I:cand){int k=I.size();if(!chks[k])chks[k]=make_unique<SymCheck>(m,K,false,k,J+1);auto d=chks[k]->det(I);auto[pos,neg]=symsigns(d);np+=pos;nn+=neg;if(!pos)throw 25;if(neg)next[I]=symdeficits(d);}cout<<"SYMEXTRA K="<<K<<" J="<<J+1<<" checked="<<cand.size()<<" positive="<<np<<" negative="<<nn<<" bad=";for(auto&[I,ds]:next){cout<<'[';printids(I);cout<<':';printids(ds);cout<<']';}cout<<'\n'<<flush;return next;}

using SP=map<Id,P>;
SP sympoly(SymCheck &chk,const Id&I,int &degree){auto v=chk.det(I);SP out;degree=-1;for(int i=0;i<(int)v.size();i++)if(!v[i].empty()){degree=max(degree,v[i].deg(0));out[chk.partitions[i]]=move(v[i]);}return out;}
SP bandsp(const SP&p,int e){SP out;for(auto&[part,v]:p){auto b=v.band(0,e);if(!b.empty())out[part]=move(b);}return out;}
Z choose(int n,int k){if(k<0||k>n)return 0;Z a=1;for(int i=1;i<=k;i++){a*=n-i+1;a/=i;}return a;}
using DP=map<pair<int,Id>,P>;
DP splitfirst(const SP&p,int shift){DP out;for(auto&[part,v]:p){for(int i=0;i<(int)part.size();i++){if(i&&part[i]==part[i-1])continue;int k=part[i];Id mu=part;mu.erase(mu.begin()+i);if(!shift)out[{k,mu}]+=v;else for(int j=0;j<=k;j++){Z w=choose(k,j);if((k-j)&1)w=-w;P &a=out[{j,mu}];for(auto&[e,z]:v.t)a.add(e,w*z);}}}return out;}
SP fixedfirst(const SP&p){SP out;for(auto&[part,v]:p){for(int i=0;i<(int)part.size();i++){if(i&&part[i]==part[i-1])continue;int k=part[i];Id mu=part;mu.erase(mu.begin()+i);if(k&1)out[mu]-=v;else out[mu]+=v;}}return out;}
SP oneplus(const SP&p){SP out;for(auto&[part,v]:p){map<int,int> counts;for(int a:part)counts[a]++;vector<pair<int,int>> gs(counts.begin(),counts.end());map<int,int> raised;auto rec=[&](auto&&self,int i)->void{if(i<(int)gs.size()){auto [d,n]=gs[i];for(int k=0;k<=n;k++){raised[d]=k;self(self,i+1);}return;}map<int,int> nc=counts;for(auto&[d,k]:raised){nc[d]-=k;nc[d+1]+=k;}Id mu;Z multiplicity=1;for(auto&[d,n]:nc){for(int j=0;j<n;j++)mu.push_back(d);auto it=raised.find(d-1);if(it!=raised.end())multiplicity*=choose(n,it->second);}reverse(mu.begin(),mu.end());for(auto&[e,a]:v.t)out[mu].add(e,a*multiplicity);};rec(rec,0);}return out;}
template<class Map>pair<long long,long long> mapsigns(const Map&p){long long pos=0,neg=0;for(auto&[k,v]:p){auto[a,b]=signs(v);pos+=a;neg+=b;}return {pos,neg};}
void sympay(int m,bool cor,int K,int J,const Bad&bad){int p=K+m;for(auto&[I,ds]:bad){int k=I.size();if(k>=m+!cor||(!I.empty()&&I.back()>K-m-J))throw runtime_error("donor low index not in prefix");SymCheck chk(m,K,cor,k,J),boundary(m,K,cor,k+1,J);int deg,bd;auto d=sympoly(chk,I,deg);Id I2=I;I2.push_back(K);auto db=sympoly(boundary,I2,bd);if(bad.count(I2))throw runtime_error("boundary donor is exceptional");cout<<"SYMPAY ";printids(I);cout<<" degree="<<deg<<" boundary degree="<<bd<<'\n'<<flush;
 for(int f:ds){if(find(ds.begin(),ds.end(),f-1)!=ds.end())throw runtime_error("overlapping donor band");auto b=splitfirst(bandsp(d,deg-f),0);auto a=bandsp(d,deg-f+1);auto prev=splitfirst(a,-1);auto sa=mapsigns(prev);DP pay=b;for(auto&[key,v]:prev){pay[key]+=(P(p+1)+c)*v;pay[{key.first+1,key.second}]+=v;}auto sp=mapsigns(pay);SP bdon=bandsp(db,deg-f+1+p-2*m);for(auto&[part,v]:oneplus(fixedfirst(a)))bdon[part]-=v;auto sb=mapsigns(bdon);cout<<" deficit="<<f<<" prev="<<sa.first<<","<<sa.second<<" pay="<<sp.first<<","<<sp.second<<" boundary="<<sb.first<<","<<sb.second<<'\n'<<flush;if(sa.second||sp.second||sb.second)throw runtime_error("signed payment obstruction");}
 }}
// Resume/pay are diagnostics only: a standalone certificate uses run from base.
Bad readbad(){Bad bad;int n;cin>>n;for(int z=0;z<n;z++){int k,d;cin>>k;Id I(k);for(int&i:I)cin>>i;cin>>d;Id ds(d);for(int&i:ds)cin>>i;if(!cin||!bad.emplace(I,ds).second)throw runtime_error("invalid exceptions");}return bad;}
void printbad(Bad bad){cout<<"FINAL ";for(auto&[I,ds]:bad){cout<<'[';printids(I);cout<<':';printids(ds);cout<<']';}cout<<'\n'<<flush;}
int main(int argc,char**argv){if(argc<7)return 1;int m=stoi(argv[1]),K=stoi(argv[3]),J=stoi(argv[4]);bool cor=string(argv[2])=="corner";string mode=argv[5];if(m<1||m>20||J<0||K<m+2*J||(cor&&J))return 1;if(getenv("FIXC"))c=P(stoi(getenv("FIXC")));if(mode=="base"){symbase(m,cor,K,J,stoi(argv[6]));return 0;}if(mode=="stair"||mode=="stairresume"){if(cor||argc<8)return 1;int targetJ=stoi(argv[7]),end=stoi(argv[6]);Bad bad;if(mode=="stair"){for(int k=1;k<=m+1;k++){auto b=symbase(m,false,K,J,k);bad.insert(b.begin(),b.end());}}else bad=readbad();while(J<targetJ){while(K<m+2*(J+1))bad=symwiden(m,false,++K,J,bad);bad=symextra(m,K,J,bad);J++;}while(K<end)bad=symwiden(m,false,++K,J,bad);printbad(bad);sympay(m,false,K,J,bad);cout<<"PASS ALL\n";return 0;}if(mode=="run"||mode=="resume"||mode=="pay"){Bad bad;if(mode=="run"){for(int k=cor?0:1;k<=m+!cor;k++){auto b=symbase(m,cor,K,J,k);bad.insert(b.begin(),b.end());}}else bad=readbad();int end=stoi(argv[6]);if(mode!="pay")while(K<end)bad=symwiden(m,cor,++K,J,bad);printbad(bad);sympay(m,cor,K,J,bad);cout<<"PASS ALL\n";return 0;}return 1;}
