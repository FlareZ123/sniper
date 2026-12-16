#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
struct Core{int d;vector<int> p;bool operator<(const Core&b)const{return tie(d,p)<tie(b.d,b.p);}};
int N=6;vector<pair<int,int>> pairs;int ix[10][10];
void prep(int n){N=n;pairs.clear();for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){ix[i][j]=ix[j][i]=pairs.size();pairs.push_back({i,j});}}
int pc(U x){return __builtin_popcountll(x);}Core canon(Core c){sort(c.p.begin(),c.p.end());return c;}
vector<Core> edits(Core c){vector<Core> out;int M=pairs.size();auto add=[&](Core x){out.push_back(canon(move(x)));};
 for(int i=0;i<M;i++)if(c.d>>i&1){Core x=c;x.d^=1<<i;add(x);Core y=x;y.p.push_back(i);add(y);for(int j=0;j<M;j++)if(!(c.d>>j&1)){Core z=x;z.d|=1<<j;add(z);}}
 for(int a=0;a<(int)c.p.size();a++){if(a&&c.p[a]==c.p[a-1])continue;int i=c.p[a];Core x=c;x.p.erase(x.p.begin()+a);add(x);if(!(c.d>>i&1)){Core y=x;y.d|=1<<i;add(y);}for(int j=0;j<M;j++)if(j!=i){Core y=x;y.p.push_back(j);add(y);}}
 for(int i=0;i<M;i++){if(!(c.d>>i&1)){Core x=c;x.d|=1<<i;add(x);}Core x=c;x.p.push_back(i);add(x);}return out;}
vector<U> graph(const Core&c){vector<U>a(N+c.p.size());auto add=[&](int i,int j){a[i]|=U(1)<<j;a[j]|=U(1)<<i;};for(int i=0;i<(int)pairs.size();i++)if(c.d>>i&1)add(pairs[i].first,pairs[i].second);for(int j=0;j<(int)c.p.size();j++){auto[a1,b]=pairs[c.p[j]];add(a1,N+j);add(b,N+j);}return a;}
bool connected(const vector<U>&a){U s=1,all=(U(1)<<a.size())-1;while(1){U t=s;for(U x=s;x;x&=x-1)t|=a[__builtin_ctzll(x)];if(t==s)return s==all;s=t;}}
bool forces(const vector<U>&a,U s){U all=(U(1)<<a.size())-1;while(s!=all){U t=s;for(U x=s;x;x&=x-1){U w=a[__builtin_ctzll(x)]&~s;if(w&&!(w&(w-1)))t|=w;}if(t==s)return false;s=t;}return true;}
U seed3(const vector<U>&a){int n=a.size();for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++){U s=(U(1)<<i)|(U(1)<<j)|(U(1)<<k);if(forces(a,s))return s;}return 0;}
using Sig=pair<int,int>;
vector<Sig> signatures(const Core&c){int p=c.p.size();vector<int> D(N),J(N);for(int i=0;i<(int)pairs.size();i++)if(c.d>>i&1){auto[a,b]=pairs[i];D[a]|=1<<b;D[b]|=1<<a;}for(int i=0;i<p;i++){auto[a,b]=pairs[c.p[i]];J[a]|=1<<i;J[b]|=1<<i;}vector<Sig> out;for(int m=0;m<1<<N;m++){int must=0;for(int i=0;i<N;i++)if(m>>i&1)must|=J[i];int free=((1<<p)-1)^must;for(int x=free;;x=(x-1)&free){int h=x|must;if(m||h){bool ok=1;for(int i=0;i<N;i++)if(!(m>>i&1)&&pc(D[i]&m)+pc(J[i]&h)==1){ok=0;break;}if(ok)out.push_back({m,h});}if(!x)break;}}return out;}
vector<int> badPar(const Core&c,const vector<Sig>&S){int p=c.p.size();int maxp=1<<p;vector<uint8_t> good(maxp);int remain=maxp;for(int i=0;i<(int)S.size();i++)for(int j=i+1;j<(int)S.size();j++){auto[m,h]=S[i];auto[n,k]=S[j];if(m&n)continue;int shared=h&k,z=0;bool ok=1;for(int q=0;q<p;q++)if(shared>>q&1){auto[a,b]=pairs[c.p[q]];int u=m|n;if(!(u>>a&1)||!(u>>b&1)){ok=0;break;}if(((m>>a)^(m>>b))&1)z|=1<<q;}if(!ok)continue;if(!shared)return {};int free=(maxp-1)^shared;for(int x=free;;x=(x-1)&free){int v=x|z;if(!good[v]){good[v]=1;if(!--remain)return {};}if(!x)break;}}
 vector<int> out;for(int i=0;i<maxp;i++)if(!good[i])out.push_back(i);return out;}
int main(int argc,char**argv){prep(6);int depth=argc>1?atoi(argv[1]):2;assert(depth>=0&&depth<=3);Core base{0,{}};for(auto[a,b]:vector<pair<int,int>>{{0,1},{0,2},{0,3},{0,5},{3,4},{3,5}})base.d|=1<<ix[a][b];for(auto[a,b]:vector<pair<int,int>>{{0,1},{0,2},{0,5},{1,3},{2,4},{4,5}})base.p.push_back(ix[a][b]);base=canon(base);set<Core> all{base},front{base};for(int it=0;it<depth;it++){set<Core> nxt;for(auto&c:front)for(auto&d:edits(c))if(all.insert(d).second)nxt.insert(d);front=move(nxt);cerr<<"depth="<<it+1<<" new="<<front.size()<<" total="<<all.size()<<"\n";}
 long long conn=0,seed=0,bad=0,par=0,sg=0;size_t iter=0;for(const auto&c:all){iter++;auto a=graph(c);if(!connected(a))continue;conn++;U s=seed3(a);if(!s)continue;seed++;auto S=signatures(c);auto pp=badPar(c,S);if(pp.empty())continue;bad++;par+=pp.size();sg+=S.size();cout<<c.d<<" "<<c.p.size();for(int i:c.p)cout<<" "<<i;cout<<" "<<s<<" "<<pp.size();for(int i:pp)cout<<" "<<i;cout<<"\n";if(iter%10000==0)cerr<<"iter="<<iter<<" conn="<<conn<<" seed="<<seed<<" bad="<<bad<<" par="<<par<<"\n";}
 cerr<<"DONE all="<<all.size()<<" conn="<<conn<<" seed3="<<seed<<" badcores="<<bad<<" parities="<<par<<" signatures="<<sg<<"\n";
}
