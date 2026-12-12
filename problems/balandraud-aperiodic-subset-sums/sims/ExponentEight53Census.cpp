// Exact residual actual-set census for exponent eight, M<=128.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;using U=__uint128_t;
int F(int m){return (m+1)*(m+1)/4+1;}
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
struct Gr{
 int a,r,d,M,N,K;vector<int> mod,str,neg,proj,cat,ord,reps,per;vector<vector<pair<U,pair<int,int>>>> trans;vector<U> sub;vector<vector<int>> affect;vector<int> sz,qrank;
 Gr(int A,int R,int D):a(A),r(R),d(D),M(1),N((1<<d)-1),K(N+(1<<a)-1){for(int j=0;j<d;++j){str.push_back(M);mod.push_back(j<a?8:j<r?4:2);M*=mod.back();}assert(M<=128);neg.resize(M);proj.resize(M);cat.resize(M);ord.resize(M);trans.resize(M);affect.resize(M);
 for(int x=0;x<M;++x){int y=0,p=0,w=0,o=1;for(int j=0;j<d;++j){int k=x/str[j]%mod[j];y+=((mod[j]-k)%mod[j])*str[j];p|=(k%2)<<j;if(j<a)w|=(k/2%2)<<j;int s=mod[j];while(s>1&&k%2==0){s/=2;k/=2;}o=max(o,s);k=x/str[j]%mod[j];if(k){U lo=0;for(int z=0;z<M;++z)if(z/str[j]%mod[j]<mod[j]-k)lo|=U(1)<<z;trans[x].push_back({lo,{k*str[j],(mod[j]-k)*str[j]}});}}neg[x]=y;proj[x]=p;cat[x]=p?p:N+w;ord[x]=o;if(o==2)per.push_back(x);if(x<y&&o>2)reps.push_back(x);}
 U all=M==128?~U(0):(U(1)<<M)-1;set<U> seen{1};vector<U> queue{1};for(size_t h=0;h<queue.size();++h){U H=queue[h];for(int x=1;x<M;++x)if(!(H>>x&1)){U J=H,B=H;while(true){B=shift(B,x);if((J&B)==B)break;J|=B;}if(J!=all&&seen.insert(J).second)queue.push_back(J);}}
 for(U H:queue)if(H!=1){int h=sub.size();sub.push_back(H);sz.push_back(pc(H));int b=0;for(int x=0;x<M;++x)if(H>>x&1)b|=1<<proj[x];int q=d-__builtin_ctz((unsigned)__builtin_popcount((unsigned)b));assert(q>0);qrank.push_back(q);for(int x:reps)if(H>>x&1)affect[x].push_back(h);}
 fprintf(stderr,"group %d %d %d M=%d reps=%zu sub=%zu\n",a,r,d,M,reps.size(),sub.size());
 }
 U shift(U B,int x)const{for(auto v:trans[x]){U l=v.first;B=((B&l)<<v.second.first)|((B&~l)>>v.second.second);}return B;}
 bool periodic(U B)const{if(pc(B)%2)return false;for(int x:per)if(shift(B,x)==B)return true;return false;}
};
struct Prof{int m;vector<int> n;};
struct Search{
 Gr&g;int m,lim;vector<int> rem,cap,cnt,chosen;vector<vector<pair<int,int>>> fibers;vector<int> order;vector<vector<int>> suf;uint64_t nodes=0;bool hit=false;
 Search(Gr&G,const Prof&p):g(G),m(p.m),lim(F(m)),rem(p.n),fibers(g.K+1),suf(g.K+1){cap.resize(g.sub.size(),-1);cnt.resize(g.sub.size());for(int h=0;h<(int)cap.size();++h)for(int k=0;k<m;++k)if(F(k)<g.sz[h]&&(1<<g.qrank[h])*F(k)<lim)cap[h]=k;}
 bool add(int x){for(int h:g.affect[x])if(cnt[h]>=cap[h])return false;for(int h:g.affect[x])++cnt[h];chosen.push_back(x);return true;}
 void undo(int x){for(int h:g.affect[x])--cnt[h];chosen.pop_back();}
 bool prune(U B,int k)const{return pc(B)+F(m-k)-1>=lim||g.periodic(B);}
 void dfs(int f,int j,int k,int left,U B){++nodes;if(hit||prune(B,k))return;if(f==(int)order.size()){if(k==m){hit=true;fprintf(stderr,"CANDIDATE m=%d support=%d:",m,pc(B));for(int x:chosen)fprintf(stderr," %d",x);fprintf(stderr,"\n");}return;}int c=order[f];if(!left){dfs(f+1,0,k,f+1==(int)order.size()?0:rem[order[f+1]],B);return;}if(j==(int)fibers[c].size()||suf[c][j]<left)return;
  for(int l=j;l<(int)fibers[c].size()&&suf[c][l]>=left;++l){auto[x,v]=fibers[c][l];U C=B;int added=0;for(int t=1;t<=min(v,left);++t){if(!add(x))break;++added;C|=g.shift(C,x);if(prune(C,k+t))break;dfs(f,l+1,k+t,left-t,C);if(hit)break;}while(added--)undo(x);if(hit)return;}
 }
 void run(){U B=1;vector<int> base;for(int j=0;j<g.a;++j){int x=g.str[j],c=g.cat[x];if(rem[c]<=0)return;--rem[c];base.push_back(x);if(!add(x))return;B|=g.shift(B,x);}for(int x:g.reps){int c=g.cat[x];assert(c>0&&c<=g.K);int v=2-count(base.begin(),base.end(),x);if(v)fibers[c].push_back({x,v});}
  for(int c=1;c<=g.K;++c){suf[c].assign(fibers[c].size()+1,0);for(int j=(int)fibers[c].size()-1;j>=0;--j)suf[c][j]=suf[c][j+1]+fibers[c][j].second;if(rem[c]>suf[c][0])return;if(rem[c])order.push_back(c);}
  // Large cardinality fibers first; ties prefer the smaller ambient fiber.
  sort(order.begin(),order.end(),[&](int x,int y){return make_pair(rem[x],-suf[x][0])>make_pair(rem[y],-suf[y][0]);});dfs(0,0,g.a,order.empty()?0:rem[order[0]],B);
 }
};
int main(){map<array<int,3>,vector<Prof>> rs;int a,r,d,m;while(scanf("%d%d%d%d",&a,&r,&d,&m)==4){int K=(1<<d)-1+(1<<a)-1;Prof p{m,vector<int>(K+1)};for(int j=1;j<=K;++j)assert(scanf("%d",&p.n[j])==1);rs[{a,r,d}].push_back(p);}uint64_t total=0;for(auto &[ar,ps]:rs){Gr g(ar[0],ar[1],ar[2]);uint64_t nodes=0;int i=0;for(auto&p:ps){Search s(g,p);s.run();nodes+=s.nodes;if(s.hit)return 1;if(++i%100==0){fprintf(stderr,"progress %d/%zu nodes=%llu\n",i,ps.size(),(unsigned long long)nodes);}}total+=nodes;printf("PASS %d %d %d profiles=%zu nodes=%llu\n",ar[0],ar[1],ar[2],ps.size(),(unsigned long long)nodes);fflush(stdout);}printf("TOTAL nodes=%llu\n",(unsigned long long)total);}
