#define main map_main
#include "PlanarMap88.cpp"
#undef main
#include <bitset>
#include <functional>
#include <tuple>
constexpr int B=213;
using BS=bitset<B+1>;
struct Core{int m;vector<U> cuts;};
bool threecon(const Map&a){if(!simple(a))return false;int n=a.size()/3;vector<U> adj(n);for(int d=0;d<(int)a.size();d++)adj[d/3]|=U(1)<<(a[d]/3);U full=(U(1)<<n)-1;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(!con(full^(U(1)<<u)^(U(1)<<v),adj))return false;return true;}
Core core(const Map&a,const Faces&f){vector<pair<int,int>> ends;for(int d=0;d<(int)a.size();d++)if(d<a[d])ends.push_back({f.id[d],f.id[a[d]]});int k=f.adj.size();U full=(U(1)<<k)-1;Core q{(int)ends.size(),{}};for(U s=1;s<full;s+=2){if(!con(s,f.adj)||!con(full^s,f.adj))continue;U mask=0;for(int i=0;i<q.m;i++){auto[x,y]=ends[i];if(((s>>x)^(s>>y))&1)mask|=U(1)<<i;}assert(mask);q.cuts.push_back(mask);}return q;}
vector<Core> primes(){auto a=base();auto f=faces(a);Map k4;for(auto& face:f.darts)for(int i=0;i<(int)face.size();i++)for(int j=i+1;j<(int)face.size();j++){auto z=ear(a,face[i],face[j]);if(threecon(z))k4=z;}assert(k4.size()==12);unordered_set<string> cur{canon(k4)};vector<Core> cs;for(int lev=0;!cur.empty();lev++){
 unordered_set<string> nxt;for(auto& key:cur){Map a=decode(key);Faces f=faces(a);Core z=core(a,f);assert(z.cuts.size()<=B);cs.push_back(z);for(auto& face:f.darts)for(int i=0;i<(int)face.size();i++)for(int j=i+1;j<(int)face.size();j++){Map b=ear(a,face[i],face[j]);if(threecon(b)&&cycles(faces(b),B)<=B)nxt.insert(canon(b));}}
 cout<<"prime vertices "<<4+2*lev<<" oriented maps "<<cur.size()<<" next "<<nxt.size()<<endl;cur=move(nxt);
 }return cs;}
using State=array<array<BS,B+1>,2>;
int count(const State&s){int n=0;for(auto &a:s)for(auto &b:a)n+=b.count();return n;}
vector<pair<int,int>> types(const State&s){vector<pair<int,int>>v;for(int p=1;p<=B;p++)for(int c=1;c<=B-p;c++)if(s[0][p][c]||s[1][p][c])v.push_back({p,c});return v;}
struct Weight{int p,minc;vector<int> cs;};
vector<Weight> weights(const State&s){vector<Weight>v;for(int p=1;p<=B;p++){Weight w{p,B+1,{}};for(int c=1;c<=B-p;c++)if(s[0][p][c]||s[1][p][c]){w.minc=min(w.minc,c);w.cs.push_back(c);}if(!w.cs.empty())v.push_back(w);}return v;}
void add(State&s,int p,int c,int a){if(p+c<=B){assert(p>=1&&c>=1&&a>=0&&a<2);s[a][p].set(c);}}
void rule_series_theta(const State&s,State&n){auto v=types(s);for(size_t i=0;i<v.size();i++){auto[p,c]=v[i];add(n,p+1,c+p,1);for(size_t j=i;j<v.size();j++){auto[q,d]=v[j];if(p*q+c+d<=B)add(n,p*q,c+d,0);if(p+q+c+d+p*q<=B)add(n,p+q,c+d+p*q,0);}}}
void rule_prime(const Core&z,const vector<Weight>&opts,State&n){int m=z.m,k=z.cuts.size();vector<int> cw(k,1);vector<vector<int>> inc(m);for(int i=0;i<k;i++)for(int e=0;e<m;e++)if(z.cuts[i]&(U(1)<<e))inc[e].push_back(i);
 auto rec=[&](auto&&self,int start,U expanded,int total,int minsum,const BS&sum)->void{
  assert(total+minsum<=B);for(int e=0;e<m;e++)if(!(expanded&(U(1)<<e))){int p=0;for(int i:inc[e])p+=cw[i];BS vals=sum<<(total-p);for(int c=B-p+1;c<=B;c++)vals.reset(c);n[0][p]|=vals;}
  for(int e=start;e<m;e++){int pe=0;for(int i:inc[e])pe+=cw[i];for(const auto&w:opts){int nt=total+(w.p-1)*pe,nmin=minsum+w.minc;if(nt+nmin>B){if(nt>B)break;continue;}BS ns;for(int c:w.cs){if(nt+minsum+c>B)break;ns|=(sum<<c);}for(int c=B-nt+1;c<=B;c++)ns.reset(c);assert(ns.any());for(int i:inc[e])cw[i]*=w.p;self(self,e+1,expanded|(U(1)<<e),nt,nmin,ns);for(int i:inc[e])cw[i]/=w.p;}}
 };BS zero;zero.set(0);rec(rec,0,0,k,0,zero);
}
int main(){auto cores=primes();State s{};for(int it=1;;it++){State n=s;auto opts=weights(s);rule_series_theta(s,n);for(auto& z:cores)rule_prime(z,opts,n);int before=count(s),after=count(n);cout<<"iteration "<<it<<" "<<after<<endl;if(before==after)break;s=move(n);}
 set<int> spectrum;for(int p=1;p<=B;p++)for(int c=1;c<=B-p;c++)if(s[0][p][c])spectrum.insert(p+c);cout<<"cores "<<cores.size()<<" states "<<count(s)<<" spectrum "<<spectrum.size()<<"\nmissing";for(int t=1;t<=B;t++)if(!spectrum.count(t))cout<<" "<<t;cout<<endl;
 set<pair<int,int>> gad;for(auto&z:cores)if(z.cuts.size()<=131){for(int e=0;e<z.m;e++){int p=0;for(U mask:z.cuts)if(mask&(U(1)<<e))p++;int w=p*(p-1)/2-((int)z.cuts.size()-p);assert(w>=0);gad.insert({p,w});}}
 cout<<"gadgets "<<gad.size()<<endl;ofstream o("prime-gadgets.txt");for(auto[p,w]:gad)o<<p<<" "<<w<<"\n";ofstream spec("prime-spectrum.txt");for(int t:spectrum)spec<<t<<"\n";
}
