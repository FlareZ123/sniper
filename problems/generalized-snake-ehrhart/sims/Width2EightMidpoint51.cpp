// Exact midpoint certificate census for short length 8.
// This diagnostic classifies a path/degree only after exact replay; a failure is not a negative value.
#include <bits/stdc++.h>
using namespace std;
using Key=uint64_t;using I=__int128_t;using Poly=unordered_map<Key,I>;using Ty=pair<int,int>;
const int a=8;int K;long long fac[9],binom[9][9],stir[9][9];vector<Ty> ts;vector<int> M;
vector<vector<Ty>> reps;set<vector<Ty>> R;
string str(I x){if(!x)return "0";bool n=x<0;if(n)x=-x;string s;while(x){s+=char('0'+x%10);x/=10;}if(n)s+='-';reverse(s.begin(),s.end());return s;}
I gcd128(I x,I y){if(x<0)x=-x;if(y<0)y=-y;while(y){I z=x%y;x=y;y=z;}return x;}
void paths(int l,int r,vector<Ty>& p){p.push_back({l,r});if(l==a&&r==a){vector<Ty> t,v;for(auto q:p)if(q.first<q.second)t.push_back(q);for(auto it=t.rbegin();it!=t.rend();it++)v.push_back({a-it->second,a-it->first});t=min(t,v);t.insert(t.begin(),{0,0});R.insert(t);}else{if(r<a)paths(l,r+1,p);if(l<r)paths(l+1,r,p);}p.pop_back();}
struct DP{long long d[9][9]={};DP(){for(int i=0;i<=a;i++)d[i][0]=1;}};
DP append(const DP& old,Ty t,int s){auto [l,r]=t;DP q;for(int i=1;i<=a;i++)for(int k=1;k<=s;k++)q.d[i][k]=q.d[i-1][k]+old.d[i][k]-old.d[i-1][k]+(l<i&&i<=r?old.d[i-1][k-1]:0);return q;}
void expand(int i,Key e,I c,Poly& p){if(i==K){p[e]+=c;return;}int m=M[i];if(!m){expand(i+1,e,c,p);return;}for(int k=1;k<=m;k++)if(stir[m][k])expand(i+1,e+(Key(k)<<(4*i)),c*stir[m][k],p);}
// Unique multiset traversal with incremental exact rook recurrence.
void polys(int start,int s,const DP& dp,Poly& p){if(s){long long c=0,den=1;for(int k=0;k<=s;k++)c+=(k%2?-1:1)*fac[k]*fac[a-k]*dp.d[a][k];c*=binom[a-1][s-1];if(c){for(int m:M)den*=fac[m];assert(fac[a]%den==0);expand(0,0,I(c)*(fac[a]/den),p);}}if(s==a)return;for(int t=start;t<K;t++){M[t]++;auto q=append(dp,ts[t],s+1);polys(t,s+1,q,p);M[t]--;}}
int deg(Key e){int d=0;for(int i=0;i<K;i++)d+=((e>>(4*i))&15);return d;}
int support(Key e){int d=0;for(int i=0;i<K;i++)d+=((e>>(4*i))&15)!=0;return d;}
struct Neg{Key e;vector<pair<Key,Key>> pr;I slack;};
void genpairs(int i,int left,Key b,Key g,const vector<pair<int,int>>& s,const Poly& p,vector<pair<Key,Key>>& out){if(i==(int)s.size()){if(left==0&&b<g){auto ib=p.find(b),ig=p.find(g);if(ib!=p.end()&&ig!=p.end()&&ib->second>0&&ig->second>0)out.emplace_back(b,g);}return;}auto [j,h]=s[i];for(int x=max(0,2*h-15);x<=min({2*h,left,15});x++)genpairs(i+1,left-x,b|(Key(x)<<(4*j)),g|(Key(2*h-x)<<(4*j)),s,p,out);}
struct Triple{Key a,b,g;I q;};
bool midpoint(const Poly& p,int d,int mode,vector<Triple>& tr){vector<Neg> ng;for(auto [e,c]:p)if(c<0){Neg n{e,{},c*2};vector<pair<int,int>> s;for(int i=0;i<K;i++){int x=(e>>(4*i))&15;if(x)s.emplace_back(i,x);}genpairs(0,d,0,0,s,p,n.pr);if(n.pr.empty())return false;for(auto [b,g]:n.pr)n.slack+=2*min(p.at(b),p.at(g));ng.push_back(move(n));}
 sort(ng.begin(),ng.end(),[&](const Neg& x,const Neg& y){if(mode==0&&x.pr.size()!=y.pr.size())return x.pr.size()<y.pr.size();if(mode==1&&x.slack!=y.slack)return x.slack<y.slack;return x.e<y.e;});
 unordered_map<Key,I> used;auto cur=[&](Key e){auto it=used.find(e);return 2*p.at(e)-(it==used.end()?0:it->second);};tr.clear();
 for(auto& n:ng){auto& pr=n.pr;sort(pr.begin(),pr.end(),[&](auto x,auto y){I u=min(cur(x.first),cur(x.second)),v=min(cur(y.first),cur(y.second));return u!=v?u>v:x<y;});I deficit=-cur(n.e);for(auto [b,g]:pr){I q=min({cur(b),cur(g),deficit/2});if(q>0){used[b]+=q;used[g]+=q;used[n.e]-=2*q;deficit-=2*q;tr.push_back({n.e,b,g,q});}}if(deficit>0)return false;}
 used.clear();for(auto t:tr){assert(t.q>0&&t.b!=t.g);for(int i=0;i<K;i++)assert(((t.b>>(4*i))&15)+((t.g>>(4*i))&15)==2*((t.a>>(4*i))&15));used[t.b]+=t.q;used[t.g]+=t.q;used[t.a]-=2*t.q;}
 for(auto [e,c]:p)assert(2*c-(used.count(e)?used.at(e):0)>=0);for(auto [e,c]:used)assert(p.count(e));return true;}
int main(int argc,char**argv){int first=argc>1?atoi(argv[1]):0,last=argc>2?atoi(argv[2]):10000;fac[0]=1;stir[0][0]=1;for(int i=1;i<=a;i++){fac[i]=fac[i-1]*i;for(int j=1;j<=i;j++)stir[i][j]=stir[i-1][j-1]-(i-1)*stir[i-1][j];}for(int i=0;i<=a;i++){binom[i][0]=binom[i][i]=1;for(int j=1;j<i;j++)binom[i][j]=binom[i-1][j]+binom[i-1][j-1];}
 vector<Ty> v;paths(0,0,v);reps.assign(R.begin(),R.end());cout<<"reps "<<reps.size()<<endl;assert(first>=0&&first<=last);last=min(last,(int)reps.size());
 for(int i=first;i<last;i++){ts=reps[i];K=ts.size();M.assign(K,0);assert(K<=16);Poly p;polys(0,0,DP(),p);vector<Poly> h(a+1);for(auto [e,c]:p)if(c)h[deg(e)][e]=c;p.clear();cout<<"PATH "<<i<<" types "<<K<<" ";for(auto [l,r]:ts)cout<<l<<r<<",";cout<<" ";bool ok=true;long long cnt=0;for(int d=1;d<=a;d++){Poly q=move(h[d]);vector<Triple> tr;bool pass=midpoint(q,d,0,tr)||midpoint(q,d,1,tr);if(pass){cnt+=tr.size();cout<<d<<":M0,"<<tr.size()<<" ";}else{cout<<d<<":FAIL ";ok=false;}cout.flush();}cout<<(ok?"PASS":"PARTIAL")<<" triples="<<cnt<<endl;}
}
