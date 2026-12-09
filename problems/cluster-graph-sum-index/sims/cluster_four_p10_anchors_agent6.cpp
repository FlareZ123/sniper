#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <stdexcept>
#include <vector>
using namespace std;
using I=int64_t;using W=__int128_t;
const int N=9; using V=array<I,N>; using R=vector<V>;
I chk(W x){if(x<-(W(1)<<61)||x>=(W(1)<<61))throw runtime_error("overflow");return I(x);}
int piv(const V& a){for(int i=0;i<N;i++)if(a[i])return i;return N;}
V norm(V a){int p=piv(a);if(p==N)return a;I g=0;for(I x:a)g=gcd(g,x);if(a[p]<0)g=-g;for(auto& x:a)x/=g;return a;}
V elim(V a,const V& b){int p=piv(b);if(!a[p])return a;I x=a[p],y=b[p];for(int j=0;j<N;j++)a[j]=chk(W(y)*a[j]-W(x)*b[j]);return norm(a);}
V red(V a,const R& r){a=norm(a);for(auto& b:r){a=elim(a,b);if(piv(a)==N)break;}return a;}
R ext(R r,const R& b){for(auto a:b){a=red(a,r);if(piv(a)==N)continue;for(auto& v:r)v=elim(v,a);r.push_back(a);sort(r.begin(),r.end(),[](auto& x,auto& y){return piv(x)<piv(y);});}return r;}
bool sub(const R& b,const R& r){for(auto a:b)if(piv(red(a,r))!=N)return false;return true;}
I det(vector<vector<I>> a){int n=a.size();if(!n)return 1;if(n==1)return a[0][0];W ans=0;for(int j=0;j<n;j++){vector<vector<I>> b(n-1);for(int i=1;i<n;i++)for(int k=0;k<n;k++)if(k!=j)b[i-1].push_back(a[i][k]);ans+=(j%2?-1:1)*W(a[0][j])*det(b);}return chk(ans);}
vector<int> freecols(const R& r){vector<int> f;int k=0;for(int i=0;i<N;i++){if(k<(int)r.size()&&piv(r[k])==i)k++;else f.push_back(i);}return f;}
vector<vector<I>> inequalities(const R& r){auto f=freecols(r);vector<vector<I>> a(N,vector<I>(f.size()));for(int j=0;j<(int)f.size();j++)a[f[j]][j]=1;for(auto& b:r)for(int j=0;j<(int)f.size();j++)a[piv(b)][j]=-b[f[j]];return a;}
bool feas(const R& r){if(r.size()==N)return false;for(auto& a:r)if(all_of(a.begin(),a.end(),[](I x){return x>=0;}))return false;auto a=inequalities(r);int d=N-r.size();int cover=0;vector<int> active;auto walk=[&](auto&& self,int start)->void{if(cover==((1<<N)-1))return;if((int)active.size()==d-1){vector<I> v(d);for(int j=0;j<d;j++){vector<vector<I>> b;for(int i:active){vector<I> row;for(int k=0;k<d;k++)if(k!=j)row.push_back(a[i][k]);b.push_back(row);}v[j]=(j%2?-1:1)*det(b);}if(all_of(v.begin(),v.end(),[](I x){return !x;}))return;int pos=0,neg=0;for(int i=0;i<N;i++){W z=0;for(int j=0;j<d;j++)z+=W(a[i][j])*v[j];if(z>0)pos|=1<<i;if(z<0)neg|=1<<i;}if(!neg)cover|=pos;if(!pos)cover|=neg;return;}for(int i=start;i<N;i++){active.push_back(i);self(self,i+1);active.pop_back();}};walk(walk,0);return cover==((1<<N)-1);}
V add(V a,const V& b,I m=1){for(int i=0;i<N;i++)a[i]=chk(W(a[i])+W(m)*b[i]);return a;}
V pref(int i){V a{};for(int j=0;j<i;j++)a[j]=1;return a;}
vector<pair<int,int>> E;int q[5][5];map<R,vector<vector<V>>> base;long long np=0;
void patterns(int k){if(k==(int)E.size()){np++;V a=add(add(pref(q[0][1]),pref(q[0][2])),pref(q[1][2]),-1);vector<V> v={a};for(int i=1;i<5;i++){V z=pref(q[0][i]);for(auto& x:z)x*=2;v.push_back(add(z,a,-1));}R eq;for(auto [i,j]:E)eq.push_back(add(add(v[i],v[j]),pref(q[i][j]),-2));R r=ext({},eq);if(feas(r))base[r].push_back(v);return;}auto [i,j]=E[k];int lo=0;for(int a=0;a<k;a++){auto [u,w]=E[a];if(u<=i&&w<=j)lo=max(lo,q[u][w]+1);}int hi=9-((3-i)+(4-j));for(int a=lo;a<=hi;a++){q[i][j]=a;patterns(k+1);}}
// Coefficients of vertex form on free coordinates, using a common denominator for the flat.
I lc(I a,I b){return chk(W(a/gcd(a,b))*b);}
vector<I> form(V v,const R& r){auto f=freecols(r);I d=1;for(auto& a:r)d=lc(d,a[piv(a)]);vector<I> ans;for(int j:f){W z=W(d)*v[j];for(auto& a:r)z-=W(d/a[piv(a)])*v[piv(a)]*a[j];ans.push_back(chk(z));}return ans;}
set<R> anchors;
void restricted6(){vector<pair<int,int>> ee;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)ee.emplace_back(i,j);int qq[6][6]{};long long all=0,ok=0;set<R> rs;auto rec=[&](auto&& self,int k)->void{if(k==(int)ee.size()){all++;V a=add(add(pref(qq[0][1]),pref(qq[0][2])),pref(qq[1][2]),-1);vector<V> v={a};for(int i=1;i<6;i++){V z=pref(qq[0][i]);for(auto& x:z)x*=2;v.push_back(add(z,a,-1));}R eq;for(auto [i,j]:ee)eq.push_back(add(add(v[i],v[j]),pref(qq[i][j]),-2));R r=ext({},eq);if(feas(r)){ok++;rs.insert(r);anchors.insert(r);}return;}auto [i,j]=ee[k];int lo=0;for(int a=0;a<k;a++){auto [u,w]=ee[a];if(u<=i&&w<=j)lo=max(lo,qq[u][w]+1);}int hi=9-((4-i)+(5-j));for(int a=lo;a<=hi;a++){qq[i][j]=a;self(self,k+1);}};rec(rec,0);cerr<<"R6 "<<all<<" "<<ok<<" "<<rs.size()<<endl;assert(all==32&&ok==14&&rs.size()==13);}
void cross(int a,int b){int qq[10][10]{};vector<pair<int,int>> ee;for(int i=0;i<a;i++)for(int j=0;j<b;j++)ee.emplace_back(i,j);long long all=0,ok=0;set<R> rs;auto rec=[&](auto&& self,int k)->void{if(k==(int)ee.size()){all++;R eq;for(auto [i,j]:ee)eq.push_back(add(add(add(pref(qq[i][j]),pref(qq[0][0])),pref(qq[i][0]),-1),pref(qq[0][j]),-1));R r=ext({},eq);if(feas(r)){ok++;rs.insert(r);anchors.insert(r);}return;}auto [i,j]=ee[k];int lo=0;for(int c=0;c<k;c++){auto [u,w]=ee[c];if(u<=i&&w<=j)lo=max(lo,qq[u][w]+1);}int hi=9-((a-1-i)+(b-1-j));for(int c=lo;c<=hi;c++){qq[i][j]=c;self(self,k+1);}};rec(rec,0);cerr<<"CROSS "<<a<<" "<<b<<" "<<all<<" "<<ok<<" "<<rs.size()<<endl;}
void output(){map<int,int> cnt;for(auto& r:anchors){cnt[r.size()]++;assert(r.size()>=7&&r.size()<=8);I D=1;for(auto& row:r)D=lc(D,row[piv(row)]);auto ff=freecols(r);vector<vector<I>> pp;for(int i=0;i<=9;i++)pp.push_back(form(pref(i),r));cout<<ff.size()<<" "<<D;for(auto& p:pp)for(I x:p)cout<<" "<<x;cout<<"\n";}cerr<<"ANCHORS ";for(auto [r,c]:cnt)cerr<<r<<":"<<c<<" ";cerr<<endl;}

int main(){for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)E.emplace_back(i,j);patterns(0);cerr<<"BASE "<<np<<" "<<base.size()<<endl;assert(np==672&&base.size()==672);set<R> seen,bad;vector<R> todo;for(auto& [r,v]:base){seen.insert(r);todo.push_back(r);}for(size_t i=0;i<todo.size();i++){R r=todo[i];for(auto& [b,v]:base){if(sub(b,r))continue;R j=ext(r,b);if(seen.count(j)||bad.count(j))continue;if(feas(j)){seen.insert(j);todo.push_back(j);}else bad.insert(j);}}cerr<<"FLATS "<<todo.size()<<" BAD "<<bad.size()<<endl;assert(todo.size()==1395);int packflats=0;long long packs=0;for(auto& r:todo){set<vector<vector<I>>> cliques;for(auto& [b,vs]:base)if(sub(b,r))for(auto& v:vs){vector<vector<I>> f;for(auto x:v)f.push_back(form(x,r));sort(f.begin(),f.end());assert(adjacent_find(f.begin(),f.end())==f.end());cliques.insert(f);}vector<vector<vector<I>>> cs(cliques.begin(),cliques.end());vector<int> choice;set<vector<I>> used;bool any=false;auto rec=[&](auto&& self,int i)->void{if(choice.size()==4){if(!any){any=true;packflats++;anchors.insert(r);}packs++;return;}for(int j=i;j<=(int)cs.size()-(4-(int)choice.size());j++){bool ok=true;for(auto& v:cs[j])if(used.count(v))ok=false;if(!ok)continue;for(auto& v:cs[j])used.insert(v);choice.push_back(j);self(self,j+1);choice.pop_back();for(auto& v:cs[j])used.erase(v);}};rec(rec,0);}cerr<<"PACKFLATS "<<packflats<<" PACKS "<<packs<<endl;assert(packflats==5&&packs==5);restricted6();for(int a=3;a<=5;a++)cross(a,10-a);output();}
