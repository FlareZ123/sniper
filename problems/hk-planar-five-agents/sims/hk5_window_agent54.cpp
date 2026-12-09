#include <array>
#include <vector>
#include <algorithm>
#include <numeric>
#include <set>
#include <cstdint>
#include <cstdio>
#include <cassert>
#include <cstdlib>
#include <fstream>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using I=int64_t;using W=__int128_t;using V=array<I,4>;
V operator+(V a,V b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}V operator-(V a,V b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}V operator*(I s,V a){for(auto&x:a)x*=s;return a;}
struct Mode{array<int,3> m;vector<int> perms;};vector<Mode>M;vector<array<int,5>> orders;int movers=3;
void generate(){array<int,3> p={0,1,movers==3?2:3};do{orders.push_back({movers,p[0],p[1],p[2],4});}while(next_permutation(p.begin(),p.end()));for(int a=0;a<32;a++)for(int b=0;b<32;b++)for(int c=0;c<(movers==3?32:1);c++){array<int,3>m={a,b,c};if(!(a&1)||!(b&2)||(movers==3&&!(c&4)))continue;bool ok=1;for(int i=0;i<movers;i++)for(int j=i+1;j<movers;j++)if((m[i]>>j&1)&&!(m[j]>>i&1))ok=0;if(!ok)continue;Mode z{m,{}};for(int k=0;k<6;k++){auto&p=orders[k];bool all=true;for(int i=0;i<movers;i++){int first=5,last=-1;for(int j=0;j<5;j++)if(m[i]>>p[j]&1){first=min(first,j);last=max(last,j);}if(last-first+1!=__builtin_popcount(m[i]))all=false;}if(all)z.perms.push_back(k);}if(!z.perms.empty())M.push_back(z);}}
struct Bounds{vector<V>L[3],U[3];};
Bounds bounds(const Mode&m,int p,const array<V,5>&x){Bounds B;auto&o=orders[p];int rank[5];for(int i=0;i<5;i++)rank[o[i]]=i;for(int i=0;i<movers;i++){int l=rank[i],r=l;while(l>0&&(m.m[i]>>o[l-1]&1))l--;while(r<4&&(m.m[i]>>o[r+1]&1))r++;B.L[i].push_back(x[i]-x[o[l]]);if(r!=rank[i])B.L[i].push_back(x[o[r]]-x[i]);if(l)B.U[i].push_back(x[i]-x[o[l-1]]);if(r<4)B.U[i].push_back(x[o[r+1]]-x[i]);}return B;}
// add strict homogeneous inequality f*g>0. All remaining variables positive.
// Return false only on a logically exact contradiction.
bool add(vector<V>&rows,V f,int mask){bool pos=false,neg=false;I d=0;for(int k=0;k<4;k++)if(mask>>k&1){pos|=f[k]>0;neg|=f[k]<0;d=gcd(d,llabs(f[k]));}if(!pos)return false;if(!neg)return true;for(int k=0;k<4;k++)f[k]/=d;rows.push_back(f);return true;}
bool reduce(vector<V>&rows,int mask){if(rows.empty())return true;sort(rows.begin(),rows.end());rows.erase(unique(rows.begin(),rows.end()),rows.end());if(rows.size()>1500)return true;for(auto&f:rows){V z;for(int k=0;k<4;k++)z[k]=-f[k];if(binary_search(rows.begin(),rows.end(),z))return false;}return true;}
long long caps=0;
// Two-dimensional positive-cone feasibility by an exact open ratio interval.
using Big=boost::multiprecision::int256_t;
struct Ratio {W ln=0,ld=1,un=1,ud=0;};
bool lessrat(W a,W b,W c,W d){if(a<=1000000000000000000LL&&b<=1000000000000000000LL&&c<=1000000000000000000LL&&d<=1000000000000000000LL)return a*d<c*b;return Big(a)*Big(d)<Big(c)*Big(b);}
bool ratioadd(Ratio&z,W a,W b){if(a<=0&&b<=0)return false;if(a>=0&&b>=0)return true;if(a>0){if(lessrat(z.ln,z.ld,-b,a)){z.ln=-b;z.ld=a;}}else{if(lessrat(b,-a,z.un,z.ud)){z.un=b;z.ud=-a;}}return lessrat(z.ln,z.ld,z.un,z.ud);}
bool fm(vector<V> rows,int mask=15){if(!reduce(rows,mask))return false;while(!rows.empty()&&__builtin_popcount(mask)>1){int dim=__builtin_popcount(mask);if(dim==2){int a=__builtin_ctz(mask),b=__builtin_ctz(mask^(1<<a));Ratio r;for(auto&v:rows)if(!ratioadd(r,v[a],v[b]))return false;return true;}int best=-1;size_t cost=-1;for(int k=0;k<4;k++)if(mask>>k&1){size_t p=0,n=0;for(auto&v:rows){p+=v[k]>0;n+=v[k]<0;}size_t z=p*n+n+(rows.size()-p-n);if(z<cost)cost=z,best=k;}assert(best>=0);int k=best;int next=mask^(1<<k);if(cost>2000000){caps++;return true;}vector<V> out;vector<V> p,n;Ratio r;int a=__builtin_ctz(next),b=__builtin_ctz(next^(1<<a));auto emit=[&](V v){if(dim==3)return ratioadd(r,v[a],v[b]);return add(out,v,next);};for(auto&v:rows){if(v[k]>0)p.push_back(v);else if(v[k]<0)n.push_back(v);else if(!emit(v))return false;}
for(auto&v:n){V z=v;z[k]=0;if(!emit(z))return false;}
for(auto&u:p)for(auto&v:n){I d=gcd(u[k],-v[k]);I aa=-v[k]/d,bb=u[k]/d;if(dim==3){if(!ratioadd(r,(W)aa*u[a]+(W)bb*v[a],(W)aa*u[b]+(W)bb*v[b]))return false;continue;}V z{};for(int l=0;l<4;l++)if(next>>l&1){W f=(W)aa*u[l]+(W)bb*v[l];if(f>1000000000000000LL||f< -1000000000000000LL){caps++;return true;}z[l]=(I)f;}if(!add(out,z,next))return false;}if(dim==3)return true;mask=next;rows.swap(out);if(!reduce(rows,mask))return false;}return true;}
struct Case{int m,p;array<V,5>x,y;Bounds B;vector<V> rows;};
vector<vector<Case>> C;
bool compare(vector<V>&rows,const Bounds&A,const Bounds&B){for(int i=0;i<movers;i++)for(int j=i;j<movers;j++){for(auto&l:A.L[i]){for(auto&u:A.U[j])if(!add(rows,u-l,15))return false;for(auto&u:B.U[j])if(!add(rows,u-l,15))return false;}for(auto&l:B.L[i]){for(auto&u:A.U[j])if(!add(rows,u-l,15))return false;for(auto&u:B.U[j])if(!add(rows,u-l,15))return false;}}return true;}
void prepare(){C.resize(M.size());for(int i=0;i<(int)M.size();i++)for(int p:M[i].perms){Case c{};c.m=i;c.p=p;auto&o=orders[p];V v{};for(int j=0;j<5;j++){c.x[o[j]]=v;if(j<4)v[j]=60;}for(int k=0;k<movers;k++){V s{};for(int j=0;j<5;j++)if(M[i].m[k]>>j&1)s=s+c.x[j];int n=__builtin_popcount(M[i].m[k]);for(auto&z:s){assert(z%n==0);z/=n;}c.y[k]=s;}for(int j=movers;j<5;j++)c.y[j]=c.x[j];c.B=bounds(M[i],p,c.x);Bounds empty;if(!compare(c.rows,c.B,empty)||!fm(c.rows))continue;C[i].push_back(c);}}
bool transition(int i,int j){for(auto&c:C[i])for(int p:M[j].perms){auto rows=c.rows;bool ok=true;auto&o=orders[p];for(int k=1;k<3;k++){V f=c.y[o[k+1]]-c.y[o[k]];if(f==V{})continue;if(!add(rows,f,15)){ok=false;break;}}if(!ok)continue;auto B=bounds(M[j],p,c.y);if(compare(rows,c.B,B)&&fm(rows))return true;}return false;}
// A prefix case stores all prior distance bounds at one common scale, current next-position forms, and exact necessary inequalities.
struct Prefix {array<V,5> next;Bounds B;vector<V> rows;};
vector<vector<int>> adj;
vector<Prefix> extend(const Prefix&c,int j,bool last){vector<Prefix> out;for(int p:M[j].perms){Prefix d;d.rows=c.rows;bool ok=true;auto&o=orders[p];for(int k=1;k<3;k++){V f=c.next[o[k+1]]-c.next[o[k]];if(f==V{})continue;if(!add(d.rows,f,15)){ok=false;break;}}if(!ok)continue;auto B=bounds(M[j],p,c.next);if(!compare(d.rows,c.B,B)||!fm(d.rows))continue;if(last){out.emplace_back();return out;}d.B=c.B;for(int k=0;k<movers;k++){d.B.L[k].insert(d.B.L[k].end(),B.L[k].begin(),B.L[k].end());d.B.U[k].insert(d.B.U[k].end(),B.U[k].begin(),B.U[k].end());for(auto&v:d.B.L[k])v=60*v;for(auto&v:d.B.U[k])v=60*v;V s{};for(int a=0;a<5;a++)if(M[j].m[k]>>a&1)s=s+(60/__builtin_popcount(M[j].m[k]))*c.next[a];d.next[k]=s;}for(int k=movers;k<5;k++)d.next[k]=60*c.next[k];out.push_back(std::move(d));}return out;}
int main(int argc,char**argv){movers=argc>1?atoi(argv[1]):3;int q=argc>2?atoi(argv[2]):3;assert(q>=3&&q<=6);generate();prepare();adj.resize(M.size());ifstream f(movers==3?"hk5_transitions_three.txt":"hk5_transitions_two.txt");int a,b;while(f>>a>>b)adj[a].push_back(b);ofstream out(argc>3?argv[3]:"hk5_windows.txt");long long count=0,nodes=0;vector<int>w;auto rec=[&](auto&&self,const vector<Prefix>&cases)->void{if((int)w.size()==q){for(int i:w)out<<i<<' ';out<<'\n';count++;return;}for(int j:adj[w.back()]){vector<Prefix> newcases;bool last=(int)w.size()==q-1;for(auto&c:cases){auto e=extend(c,j,last);if(!e.empty()){newcases.insert(newcases.end(),make_move_iterator(e.begin()),make_move_iterator(e.end()));if(last)break;}}nodes++;if(newcases.empty())continue;w.push_back(j);self(self,newcases);w.pop_back();}};for(int i=0;i<(int)M.size();i++){vector<Prefix> cases;for(auto&c:C[i])cases.push_back({c.y,c.B,c.rows});w={i};rec(rec,cases);if(i%50==49){printf("m=%d q=%d i=%d words=%lld nodes=%lld caps=%lld\n",movers,q,i,count,nodes,caps);fflush(stdout);}}printf("m=%d q=%d words=%lld nodes=%lld caps=%lld\n",movers,q,count,nodes,caps);}
