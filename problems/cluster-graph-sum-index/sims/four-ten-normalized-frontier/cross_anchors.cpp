#include <algorithm>
#include <array>
#include <cassert>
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
#ifndef N
#define N 11
#endif
using V=array<I,N>; using R=vector<V>;
I chk(W x){if(x<-(W(1)<<61)||x>=(W(1)<<61))throw runtime_error("overflow");return I(x);}
int piv(const V& a){for(int i=0;i<N;i++)if(a[i])return i;return N;}
V norm(V a){int p=piv(a);if(p==N)return a;I g=0;for(I x:a)g=gcd(g,x);if(a[p]<0)g=-g;for(auto& x:a)x/=g;return a;}
V elim(V a,const V& b){int p=piv(b);if(!a[p])return a;I x=a[p],y=b[p];for(int j=0;j<N;j++)a[j]=chk(W(y)*a[j]-W(x)*b[j]);return norm(a);}
V red(V a,const R& r){a=norm(a);for(auto& b:r){a=elim(a,b);if(piv(a)==N)break;}return a;}
R ext(R r,const V& b){auto a=red(b,r);if(piv(a)==N)return r;for(auto& v:r)v=elim(v,a);r.push_back(a);sort(r.begin(),r.end(),[](auto& x,auto& y){return piv(x)<piv(y);});return r;}
bool signs(const R& r){if(r.size()==N)return false;for(auto& a:r)if(all_of(a.begin(),a.end(),[](I x){return x>=0;}))return false;return true;}
I det(vector<vector<I>> a){int n=a.size();if(!n)return 1;I prev=1,sgn=1;for(int k=0;k<n-1;k++){int i=k;while(i<n&&!a[i][k])i++;if(i==n)return 0;if(i!=k){swap(a[i],a[k]);sgn=-sgn;}I p=a[k][k];for(i=k+1;i<n;i++)for(int j=k+1;j<n;j++){W z=W(a[i][j])*p-W(a[i][k])*a[k][j];assert(z%prev==0);a[i][j]=chk(z/prev);}for(i=k+1;i<n;i++)a[i][k]=0;prev=p;}return chk(W(sgn)*a[n-1][n-1]);}
vector<int> freecols(const R& r){vector<int> f;int k=0;for(int i=0;i<N;i++){if(k<(int)r.size()&&piv(r[k])==i)k++;else f.push_back(i);}return f;}
vector<vector<I>> inequalities(const R& r){auto f=freecols(r);vector<vector<I>> a(N,vector<I>(f.size()));for(int j=0;j<(int)f.size();j++)a[f[j]][j]=1;for(auto& b:r)for(int j=0;j<(int)f.size();j++)a[piv(b)][j]=-b[f[j]];return a;}
bool feas(const R& r){if(!signs(r))return false;auto a=inequalities(r);int d=N-r.size();int cover=0;vector<int> active;auto walk=[&](auto&& self,int start)->void{if(cover==((1<<N)-1))return;if((int)active.size()==d-1){vector<I> v(d);for(int j=0;j<d;j++){vector<vector<I>> b;for(int i:active){vector<I> row;for(int k=0;k<d;k++)if(k!=j)row.push_back(a[i][k]);b.push_back(row);}v[j]=(j%2?-1:1)*det(b);}if(all_of(v.begin(),v.end(),[](I x){return !x;}))return;int pos=0,neg=0;for(int i=0;i<N;i++){W z=0;for(int j=0;j<d;j++)z+=W(a[i][j])*v[j];if(z>0)pos|=1<<i;if(z<0)neg|=1<<i;}if(!neg)cover|=pos;if(!pos)cover|=neg;return;}for(int i=start;i<=N-(d-1-(int)active.size());i++){active.push_back(i);self(self,i+1);active.pop_back();}};walk(walk,0);return cover==((1<<N)-1);}
V add(V a,const V& b,I m=1){for(int i=0;i<N;i++)a[i]=chk(W(a[i])+W(m)*b[i]);return a;}
V pref(int i){V a{};for(int j=0;j<i;j++)a[j]=1;return a;}
I lc(I a,I b){return chk(W(a/gcd(a,b))*b);}
vector<I> form(V v,const R& r){auto f=freecols(r);I d=1;for(auto& a:r)d=lc(d,a[piv(a)]);vector<I> ans;for(int j:f){W z=W(d)*v[j];for(auto& a:r)z-=W(d/a[piv(a)])*v[piv(a)]*a[j];ans.push_back(chk(z));}return ans;}
set<R> anchors;map<R,bool> leafFeas;
// Ordered a-by-b rank grid. Keep the exact rowspace of all established
// rectangle equations, discard only a nonnegative nonzero row or an empty
// positive cone. Equality constraints are checked as soon as available.
void cross(int a,int b){int qq[10][10]{};long long calls=0,leaves=0,ok=0,signbad=0;set<R> rs;
 auto rec=[&](auto&& self,int k,const R&r)->void{calls++;if(k==a*b){leaves++;auto it=leafFeas.find(r);bool f;if(it==leafFeas.end()){f=feas(r);leafFeas.emplace(r,f);}else f=it->second;if(f){ok++;rs.insert(r);anchors.insert(r);}return;}int i=k/b,j=k%b;int lo=0;if(i)lo=max(lo,qq[i-1][j]+1);if(j)lo=max(lo,qq[i][j-1]+1);int hi=N-((a-1-i)+(b-1-j));for(int x=lo;x<=hi;x++){qq[i][j]=x;if(i&&j){auto e=add(add(add(pref(x),pref(qq[0][0])),pref(qq[i][0]),-1),pref(qq[0][j]),-1);R rr=ext(r,e);if(!signs(rr)){signbad++;continue;}self(self,k+1,rr);}else self(self,k+1,r);}};
 rec(rec,0,{});cerr<<"CROSS "<<a<<" "<<b<<" calls "<<calls<<" leaves "<<leaves<<" feasible "<<ok<<" spaces "<<rs.size()<<" signbad "<<signbad<<"\n";
}
void output(){map<int,int> cnt;for(auto& r:anchors){cnt[N-r.size()]++;I D=1;for(auto& row:r)D=lc(D,row[piv(row)]);auto ff=freecols(r);cout<<ff.size()<<" "<<D;for(int i=0;i<=N;i++)for(I x:form(pref(i),r))cout<<" "<<x;cout<<"\n";}cerr<<"ANCHORS ";for(auto [d,c]:cnt)cerr<<d<<":"<<c<<" ";cerr<<endl;}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):3,hi=argc>2?atoi(argv[2]):5;for(int a=lo;a<=hi;a++)cross(a,10-a);output();}
