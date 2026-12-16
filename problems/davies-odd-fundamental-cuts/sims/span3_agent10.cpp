#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <tuple>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=__uint128_t;
constexpr int W=3,G=4,M=1<<G,MAXS=5,MAXSUB=67;
using State=array<Mask,MAXS>;
using Tup=array<int,W>;
struct Rel{int i,j,k,l,m,add,share;auto operator<=>(const Rel&) const=default;};
struct TableKey {int l,m,add,share;auto operator<=>(const TableKey&) const=default;};
struct Table {vector<int8_t> v;};
struct Comb{int p,b,c,wp,wb,wc;vector<pair<Rel,int>> rels;vector<Table> tabs;};
vector<Tup> shapes[W+1]; map<Tup,int> si[W+1];
vector<array<int,3>> perms;
vector<int> members[M];int sizes[M];
vector<uint16_t> subs[W+1];map<uint16_t,int> subi[W+1];
vector<vector<int>> subrows[W+1];vector<Mask> up[W+1];
vector<State> states[W+1];
vector<Comb> combs;
int rowperm[6][1<<(2*W)];
int lowbit(Mask x){uint64_t l=x;if(l)return __builtin_ctzll(l);return 64+__builtin_ctzll(uint64_t(x>>64));}
Tup norm(const Tup&t,int n){Tup out{};int name[4]={},next=1;for(int i=0;i<n;i++){int x=t[i];if(!name[x])name[x]=next++;out[i]=name[x];}return out;}
int xortup(const Tup&t,int n){int x=0;for(int i=0;i<n;i++)x^=t[i];return x;}
void enumtuples(int n,int i,Tup&t,set<Tup>&s){if(i==n){s.insert(norm(t,n));return;}for(int c=1;c<=3;c++){t[i]=c;enumtuples(n,i+1,t,s);}}
vector<int> permfor(const Tup&s,const Tup&t,int n){vector<int>o;for(int j=0;j<6;j++){bool ok=true;for(int i=0;i<n;i++)if(perms[j][s[i]-1]!=t[i])ok=false;if(ok)o.push_back(j);}return o;}
int packed(const Tup&t,int n,int mask){int r=0;for(int j=0;j<n;j++)r|=t[j]<<(2*members[mask][j]);return r;}
void enumrel(int p,int b,int c,vector<int>& gs,int at,array<array<int,G>,3>& bygroup,set<Rel>&out){
 if(at<(int)gs.size()){
  int g=gs[at];vector<int>occ;int ms[3]={p,b,c};for(int i=0;i<3;i++)if(ms[i]&(1<<g))occ.push_back(i);assert(occ.size()>=2);
  if(occ.size()==2){for(int x=1;x<=3;x++){for(int i:occ)bygroup[i][g]=x;enumrel(p,b,c,gs,at+1,bygroup,out);}}
  else for(auto q:perms){for(int i=0;i<3;i++)bygroup[i][g]=q[i];enumrel(p,b,c,gs,at+1,bygroup,out);}return;
 }
 int ms[3]={p,b,c},nn[3]={sizes[p],sizes[b],sizes[c]},is[3];array<Tup,3>t{},s{};
 for(int i=0;i<3;i++){for(int j=0;j<nn[i];j++)t[i][j]=bygroup[i][members[ms[i]][j]];s[i]=norm(t[i],nn[i]);is[i]=si[nn[i]].at(s[i]);}
 if(t[0]!=s[0])return;
 int add=xortup(t[0],nn[0])?0:packed(t[0],nn[0],p);
 int share=(b==c&&!(b&p)&&!xortup(t[1],nn[1]))?packed(t[1],nn[1],b):0;
 if((p==b&&!(p&c))||(p==c&&!(p&b)))add=0;
 for(int l:permfor(s[1],t[1],nn[1]))for(int m:permfor(s[2],t[2],nn[2]))out.insert({is[0],is[1],is[2],l,m,add,share});
}
void makesubs(int w){int q=1<<(2*(w-1));set<uint16_t> all{1};vector<uint16_t> work{1};for(size_t i=0;i<work.size();i++){uint16_t s=work[i];for(int a=1;a<q;a++)if(!(s&(1<<a))){uint16_t t=s;for(int b=0;b<q;b++)if(s&(1<<b))t|=1<<(a^b);if(all.insert(t).second)work.push_back(t);}}sort(work.begin(),work.end(),[](auto a,auto b){return pair{__builtin_popcount(a),a}<pair{__builtin_popcount(b),b};});subs[w]=work;assert(work.size()<=MAXSUB);for(int i=0;i<(int)work.size();i++){uint16_t s=work[i];subi[w][s]=i;vector<int> rows;for(int x=0;x<q;x++)if(s&(1<<x)){int z=0;for(int j=0;j<w-1;j++)z^=(x>>(2*j))&3;rows.push_back(x|(z<<(2*(w-1))));}subrows[w].push_back(rows);Mask u=0;for(int j=0;j<(int)work.size();j++)if((s&work[j])==s)u|=Mask(1)<<j;up[w].push_back(u);}}
int embed(int row,int m,int perm){row=rowperm[perm][row];int r=0;for(int i=0;i<sizes[m];i++)r|=((row>>(2*i))&3)<<(2*members[m][i]);return r;}
vector<vector<int>> embsubs(int m,int perm){vector<vector<int>> out;for(auto&v:subrows[sizes[m]]){vector<int> r;for(int x:v)r.push_back(embed(x,m,perm));out.push_back(r);}return out;}
Table maketable(const Comb&co,TableKey k){auto A=embsubs(co.b,k.l),B=embsubs(co.c,k.m);Table t;t.v.assign(A.size()*B.size(),-1);vector<bitset<1<<(2*G)>> AM,BM;for(auto&a:A){bitset<1<<(2*G)>v;for(int x:a)v.set(x);AM.push_back(v);}for(auto&b:B){bitset<1<<(2*G)>v;for(int x:b)v.set(x);BM.push_back(v);}bitset<1<<(2*G)> inter;inter.set(0);if(k.share)inter.set(k.share);int parentmask=(1<<(2*co.wp))-1,shortmask=(1<<(2*(co.wp-1)))-1;
 for(int i=0;i<(int)A.size();i++)for(int j=0;j<(int)B.size();j++){if((AM[i]&BM[j])!=inter)continue;bitset<1<<(2*G)> sum;for(int x:A[i])for(int y:B[j])sum.set(x^y);if(k.add&&sum[k.add])continue;uint16_t s=0;for(int x=0;x<=parentmask;x++)if(sum[x]||(k.add&&sum[x^k.add]))s|=1<<(x&shortmask);t.v[i*B.size()+j]=subi[co.wp].at(s);}
 return t;
}
Mask minimal(int w,Mask u){Mask out=0;while(u){int i=lowbit(u);out|=Mask(1)<<i;u&=~up[w][i];}return out;}
State transfer(const Comb&co,const State&x,const State&y){State z{};array<Mask,MAXS> a{},b{};for(int j=0;j<(int)shapes[co.wb].size();j++)a[j]=minimal(co.wb,x[j]);for(int j=0;j<(int)shapes[co.wc].size();j++)b[j]=minimal(co.wc,y[j]);Mask full=up[co.wp][0];int n=subs[co.wc].size();for(auto&[r,t]:co.rels){if(z[r.i]==full)continue;Mask A=a[r.j],B=b[r.k];if(!A||!B)continue;auto&tab=co.tabs[t].v;while(A){int i=lowbit(A);A&=A-1;Mask BB=B;while(BB){int j=lowbit(BB);BB&=BB-1;int k=tab[i*n+j];if(k>=0)z[r.i]|=up[co.wp][k];}}}return z;}
bool weaker(const State&a,const State&b,int w){for(int i=0;i<(int)shapes[w].size();i++)if((a[i]&b[i])!=a[i])return false;return true;}
bool insertstate(vector<State>&v,const State&z,int w){for(auto&a:v)if(weaker(a,z,w))return false;v.erase(remove_if(v.begin(),v.end(),[&](const State&a){return weaker(z,a,w);}),v.end());v.push_back(z);return true;}
void printstate(const State&s,int w){for(int i=0;i<(int)shapes[w].size();i++){Mask m=minimal(w,s[i]);cerr<<" [";while(m){int j=lowbit(m);m&=m-1;cerr<<subs[w][j]<<",";}cerr<<"]";}cerr<<endl;}
int main(){auto start=chrono::steady_clock::now();array<int,3>p{1,2,3};do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));for(int i=0;i<6;i++)for(int x=0;x<(1<<(2*W));x++){int y=0;for(int g=0;g<W;g++){int a=(x>>(2*g))&3;if(a)y|=perms[i][a-1]<<(2*g);}rowperm[i][x]=y;}
 for(int m=1;m<M;m++){for(int g=0;g<G;g++)if(m&(1<<g))members[m].push_back(g);sizes[m]=members[m].size();}
 for(int w=1;w<=W;w++){set<Tup>s;Tup t{};enumtuples(w,0,t,s);for(auto x:s){si[w][x]=shapes[w].size();shapes[w].push_back(x);}makesubs(w);cout<<"width "<<w<<": shapes "<<shapes[w].size()<<" subspaces "<<subs[w].size()<<endl;}
 size_t allrel=0,alltab=0;
 for(int w=1;w<=W;w++){int p=(1<<w)-1;for(int b=1;b<M;b++)for(int c=1;c<M;c++){if(sizes[b]>W||sizes[c]>W||((b|c)&p)!=p||((b^c)&~p))continue;int unionmask=p|b|c;if(unionmask&(unionmask+1))continue;if(b>c)continue;Comb co{p,b,c,w,sizes[b],sizes[c]};set<Rel>out;array<array<int,G>,3>bygroup{};enumrel(p,b,c,members[unionmask],0,bygroup,out);assert(!out.empty());map<TableKey,int>ti;for(auto&r:out){TableKey k{r.l,r.m,r.add,r.share};if(!ti.contains(k)){ti[k]=co.tabs.size();co.tabs.push_back(maketable(co,k));}co.rels.push_back({r,ti[k]});}allrel+=co.rels.size();alltab+=co.tabs.size();combs.push_back(move(co));}}
 cout<<"combs "<<combs.size()<<" rels "<<allrel<<" tabs "<<alltab<<endl;State leaf{};leaf[0]=up[1][0];states[1].push_back(leaf);
 for(int it=1;;it++){vector<State> old[W+1];for(int w=1;w<=W;w++)old[w]=states[w];long long tests=0,added=0;for(auto&co:combs)for(auto&x:old[co.wb])for(auto&y:old[co.wc]){tests++;State z=transfer(co,x,y);if(insertstate(states[co.wp],z,co.wp)){added++;if(co.wp==1&&!z[0]){cerr<<"FAIL profile "<<co.p<<","<<co.b<<","<<co.c<<" round "<<it<<endl;printstate(x,co.wb);printstate(y,co.wc);return 1;}}}cout<<"round "<<it<<" added "<<added<<" tests "<<tests<<" states";for(int w=1;w<=W;w++)cout<<" "<<states[w].size();cout<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;if(!added)break;}
 long long checks=0;for(auto&co:combs)for(auto&x:states[co.wb])for(auto&y:states[co.wc]){checks++;auto z=transfer(co,x,y);bool ok=false;for(auto&s:states[co.wp])if(weaker(s,z,co.wp)){ok=true;break;}assert(ok);}cout<<"CLOSED "<<checks<<" exact checks"<<endl;for(int w=1;w<=W;w++){cerr<<"WIDTH "<<w<<endl;for(auto&s:states[w])printstate(s,w);}
}
