// Exact integer polynomial certificates for the short-chain length-seven frontier.
// Build: g++ -O3 -std=c++17 Width2Seven23.cpp -o width2seven
// Run: ./width2seven [first_rep] [last_rep_exclusive] (default 0,232).
// Packed four-bit exponents, degree at most 11. __int128 coefficients.
#include <bits/stdc++.h>
using namespace std;
using Key=uint64_t;using I=__int128_t;using Poly=unordered_map<Key,I>;
using Ty=pair<int,int>;
int a,K;long long fac[20],binom[20][20],stir[20][20];vector<Ty> ts;vector<int> M;
vector<vector<Ty>> reps;set<vector<Ty>> R;
void paths(int l,int r,vector<Ty>& p){p.push_back({l,r});if(l==a&&r==a){vector<Ty> t,v;for(auto q:p)if(q.first<q.second)t.push_back(q);for(auto it=t.rbegin();it!=t.rend();it++)v.push_back({a-it->second,a-it->first});t=min(t,v);t.insert(t.begin(),{0,0});R.insert(t);}else{if(r<a)paths(l,r+1,p);if(l<r)paths(l+1,r,p);}p.pop_back();}
long long NC(const vector<Ty>& cols){int n=cols.size();long long dp[9][9]={};for(int i=0;i<=a;i++)dp[i][0]=1;for(auto [l,r]:cols){long long old[9][9];memcpy(old,dp,sizeof(dp));for(int i=1;i<=a;i++)for(int k=1;k<=n;k++)dp[i][k]=dp[i-1][k]+old[i][k]-old[i-1][k]+(l<i&&i<=r?old[i-1][k-1]:0);}long long c=0;for(int k=0;k<=n;k++)c+=(k%2?-1:1)*fac[k]*fac[a-k]*dp[a][k];return c*binom[a-1][n-1];}
// fixed type sequences, cache actual short multiset counts across all paths
unordered_map<Key,long long> cache;
void expand(int i,Key e,I c,Poly& p){if(i==K){p[e]+=c;return;}int m=M[i];if(!m){expand(i+1,e,c,p);return;}for(int k=1;k<=m;k++)if(stir[m][k])expand(i+1,e+(Key(k)<<(4*i)),c*stir[m][k],p);}
void compositions(int i,int rem,int n,Poly& p){if(i==K-1){M[i]=rem;vector<Ty> cols;Key code=0;long long den=1;for(int j=0;j<K;j++){den*=fac[M[j]];for(int k=0;k<M[j];k++){cols.push_back(ts[j]);code=(code<<6)|(ts[j].first*8+ts[j].second);}}// leading empty columns need unambiguous length tag
 code|=Key(n)<<(6*a);auto it=cache.find(code);long long C;if(it==cache.end()){C=NC(cols);cache[code]=C;}else C=it->second;if(C){assert(fac[a]%den==0);expand(0,0,I(C)*(fac[a]/den),p);}return;}for(int j=0;j<=rem;j++){M[i]=j;compositions(i+1,rem-j,n,p);}}
int deg(Key e){int d=0;for(int i=0;i<K;i++)d+=((e>>(4*i))&15);return d;}
struct Neg{Key e;vector<pair<Key,Key>> pr;I slack;};
void genpairs(int i,int left,Key b,Key g,const vector<pair<int,int>>& s,const Poly& p,vector<pair<Key,Key>>& out){if(i==(int)s.size()){if(left==0&&b<g){auto ib=p.find(b),ig=p.find(g);if(ib!=p.end()&&ig!=p.end()&&ib->second>0&&ig->second>0)out.emplace_back(b,g);}return;}auto [j,h]=s[i];for(int x=max(0,2*h-15);x<=min({2*h,left,15});x++)genpairs(i+1,left-x,b|(Key(x)<<(4*j)),g|(Key(2*h-x)<<(4*j)),s,p,out);}
struct Triple{Key a,b,g;I q;};
bool cert(const Poly& p,int d,int mode,vector<Triple>& tr){vector<Neg> ng;for(auto [e,c]:p)if(c<0){Neg n{e,{},c*2};vector<pair<int,int>> s;for(int i=0;i<K;i++){int x=(e>>(4*i))&15;if(x)s.emplace_back(i,x);}genpairs(0,d,0,0,s,p,n.pr);if(n.pr.empty())return false;for(auto [b,g]:n.pr)n.slack+=2*min(p.at(b),p.at(g));ng.push_back(move(n));}
 sort(ng.begin(),ng.end(),[&](const Neg& x,const Neg& y){if(mode==0&&x.pr.size()!=y.pr.size())return x.pr.size()<y.pr.size();if(mode==1&&x.slack!=y.slack)return x.slack<y.slack;return x.e<y.e;});
 unordered_map<Key,I> used;auto cur=[&](Key e){auto it=used.find(e);return 2*p.at(e)-(it==used.end()?0:it->second);};tr.clear();
 for(auto& n:ng){auto& pr=n.pr;sort(pr.begin(),pr.end(),[&](auto x,auto y){I u=min(cur(x.first),cur(x.second)),v=min(cur(y.first),cur(y.second));return u!=v?u>v:x<y;});I deficit=-cur(n.e);for(auto [b,g]:pr){I q=min({cur(b),cur(g),deficit/2});if(q>0){used[b]+=q;used[g]+=q;used[n.e]-=2*q;deficit-=2*q;tr.push_back({n.e,b,g,q});}}if(deficit>0)return false;}
 // independent exact coefficient replay, including midpoint digit checks
 used.clear();for(auto t:tr){assert(t.q>0&&t.b!=t.g);for(int i=0;i<K;i++)assert(((t.b>>(4*i))&15)+((t.g>>(4*i))&15)==2*((t.a>>(4*i))&15));used[t.b]+=t.q;used[t.g]+=t.q;used[t.a]-=2*t.q;}
 for(auto [e,c]:p)assert(2*c-(used.count(e)?used.at(e):0)>=0);for(auto [e,c]:used)assert(p.count(e));return true;}
Poly elev(const Poly& p,vector<int> inds){Poly q; q.reserve(p.size()*2);for(auto [e,c]:p)if(c)for(int i:inds){assert(((e>>(4*i))&15)<15);q[e+(Key(1)<<(4*i))]+=c;}for(auto it=q.begin();it!=q.end();){if(it->second==0)it=q.erase(it);else ++it;}return q;}
int main(int argc,char**argv){a=7;int first=argc>1?atoi(argv[1]):0,last=argc>2?atoi(argv[2]):232,maxN=4;assert(0<=first&&first<=last&&last<=232);fac[0]=1;stir[0][0]=1;for(int i=1;i<=15;i++){fac[i]=fac[i-1]*i;for(int j=1;j<=i;j++)stir[i][j]=stir[i-1][j-1]-(i-1)*stir[i-1][j];}for(int i=0;i<20;i++){binom[i][0]=binom[i][i]=1;for(int j=1;j<i;j++)binom[i][j]=binom[i-1][j-1]+binom[i-1][j];}
 vector<Ty> v;paths(0,0,v);reps.assign(R.begin(),R.end());cout<<"reps "<<reps.size()<<endl;assert(reps.size()==232);
 for(int i=first;i<min(last,int(reps.size()));i++){ts=reps[i];K=ts.size();M.resize(K);Poly p;for(int n=1;n<=a;n++)compositions(0,n,n,p);vector<Poly> h(a+1);for(auto [e,c]:p)if(c)h[deg(e)][e]=c;p.clear();vector<int> inds(K);iota(inds.begin(),inds.end(),0);cout<<"PATH "<<i<<" types "<<K<<" ";bool ok=true;long long cnt=0;vector<int> ns;for(int d=1;d<=a;d++){Poly q=move(h[d]);vector<Triple> tr;bool pass=false;for(int N=0;N<=maxN;N++){if(cert(q,d+N,0,tr)||cert(q,d+N,1,tr)){pass=true;cnt+=tr.size();ns.push_back(N);cout<<d<<":"<<N<<","<<tr.size()<<" ";cout.flush();break;}if(N<maxN)q=elev(q,inds);}if(!pass){assert(i<2&&d==7);cout<<"UNCERTIFIED d="<<d<<" terms="<<q.size()<<endl;ok=false;break;}}
 assert(ok==(i>=2));if(ok)cout<<"PASS triples="<<cnt<<endl;}
}
