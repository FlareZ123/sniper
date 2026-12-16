// Independent weighted half-square verification with split-specific diametral profile cutoff.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
#include <unordered_map>
#include <unordered_set>
#include <fstream>
#include <functional>
#include <numeric>
#include <array>
#include <map>
#include <sstream>
#include <cstdint>
using namespace std;
using R=uint32_t;using E=__uint128_t;using I=int64_t;
constexpr int MAX=16;
struct Hash {size_t operator()(E e)const{return (uint64_t)e*0x9e3779b97f4a7c15ULL ^ (uint64_t)(e>>64)*0xc2b2ae3d27d4eb4fULL;}};
int bit(E x){assert(x);uint64_t l=x;return l?__builtin_ctzll(l):64+__builtin_ctzll(uint64_t(x>>64));}
int pop(E x){return __builtin_popcountll(uint64_t(x))+__builtin_popcountll(uint64_t(x>>64));}
I c2(I n){return n*(n-1)/2;}
I choose(int n,int k){if(k<0||k>n)return 0;I z=1;for(int i=1;i<=k;i++)z=z*(n-i+1)/i;return z;}
I balanced(int k,int p){if(p<k)return 0;I z=1;for(int i=0;i<k;i++)z*=p/k+(i<p%k);return z;}
I K(int n){static I small[]={0,1,3,6,12,20,33,49,74,105,151,209,303,421,605};if(n<=14)return small[n];int k=(n-(n%3==0?6:n%3==1?10:8))/3;I p=1;for(int i=0;i<k;i++)p*=3;return (n%3==0?121*p+66*k-9:n%3==1?529*p+66*k+31:253*p+66*k+11)/4;}
vector<int> canonical(int n){vector<int>w={1,2};if(n%3==1)w.push_back(2);int k=(n-(n%3==0?6:n%3==1?10:8))/3;w.insert(w.end(),k,3);if(n%3)w.push_back(2);w.push_back(2);w.push_back(1);return w;}
struct Graph{int n;array<R,MAX>a{};Graph(int n=0):n(n){}Graph(int n,E e):n(n){int k=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++,k++)if(e>>k&1){a[i]|=1u<<j;a[j]|=1u<<i;}}E mask(const vector<int>&p)const{E e=0;int k=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++,k++)if(a[p[i]]>>p[j]&1)e|=E(1)<<k;return e;}Graph extend(R b)const{Graph g=*this;g.n++;g.a[n]=b;for(R z=b;z;z&=z-1)g.a[__builtin_ctz(z)]|=1u<<n;return g;}};
struct Canon {E key;int newColor;};
Canon canon(const Graph&g){int n=g.n;vector<int> c(n),nc(n);while(true){int k=*max_element(c.begin(),c.end())+1;array<array<int,MAX+1>,MAX>sig{};for(int i=0;i<n;i++){sig[i][0]=c[i];for(R z=g.a[i];z;z&=z-1)sig[i][1+c[__builtin_ctz(z)]]++;}vector<int> p(n);iota(p.begin(),p.end(),0);sort(p.begin(),p.end(),[&](int i,int j){return sig[i]<sig[j];});int cur=0;for(int j=0;j<n;j++){if(j&&sig[p[j]]!=sig[p[j-1]])cur++;nc[p[j]]=cur;}c.swap(nc);if(cur+1==k)break;}
 vector<vector<int>>cell(*max_element(c.begin(),c.end())+1);for(int i=0;i<n;i++)cell[c[i]].push_back(i);vector<int> p;E best=~E(0);function<void(int,R)> go=[&](int k,R used){if(k==(int)cell.size()){best=min(best,g.mask(p));return;}if(__builtin_popcount(used)==(int)cell[k].size()){go(k+1,0);return;}for(int j=0;j<(int)cell[k].size();j++)if(!(used>>j&1)){int v=cell[k][j];bool twin=false;for(int i=0;i<j;i++)if(!(used>>i&1)){int u=cell[k][i];if(!((g.a[u]^g.a[v])&~((1u<<u)|(1u<<v)))){twin=true;break;}}if(twin)continue;p.push_back(v);go(k,used|(1u<<j));p.pop_back();}};go(0,0);return {best,c[n-1]};}
vector<E> baseGraphs(int n){string fn="half32-base-"+to_string(n)+".bin";ifstream in(fn,ios::binary);if(in){size_t z;in.read((char*)&z,sizeof(z));vector<E>v(z);in.read((char*)v.data(),z*sizeof(E));assert(in);return v;}if(n==1)return {0};auto prev=baseGraphs(n-1);unordered_set<E,Hash> seen;for(E e:prev){Graph g(n-1,e);int mind=n;for(int i=0;i<n-1;i++)mind=min(mind,__builtin_popcount(g.a[i]));for(R b=0;b<(1u<<(n-1));b++){int k=__builtin_popcount(b);if(k>mind+1)continue;Graph h=g.extend(b);bool ok=true;for(int i=0;i<n-1;i++)if(__builtin_popcount(h.a[i])<k){ok=false;break;}if(!ok)continue;auto c=canon(h);if(c.newColor==0)seen.insert(c.key);}}
 vector<E>v(seen.begin(),seen.end());sort(v.begin(),v.end());ofstream out(fn,ios::binary);size_t z=v.size();out.write((char*)&z,sizeof(z));out.write((char*)v.data(),z*sizeof(E));assert(out);cerr<<"base "<<n<<" "<<z<<endl;return v;}
struct Trace{vector<int> p;vector<E> cover;int b=0;I weight=1;vector<vector<int>> types;};
struct Type{R mask;E edges;I M;};
struct Half{
 Graph g;int r,s,D,target,ne=0,diam=0;I denom=1,weights[MAX+1]{},goal,gap;E all=0;array<E,MAX>inc{};E em[MAX][MAX]{},co[128]{};int ix[MAX][MAX]{},dist[MAX][MAX]{};vector<int>ord;vector<Trace> tr;vector<Type> types;I rowM[MAX]{},edgeM[128]{},endM[MAX][MAX]{};I rowCap[MAX]{};I total=0;
 Half(Graph g,int s,int D,int target,I goal,I gap):g(g),r(g.n),s(s),D(D),target(target),goal(goal),gap(gap){for(int k=0;k<=min(r,D+1);k++)denom=lcm(denom,choose(r,k));for(int k=0;k<=min(r,D+1);k++)weights[k]=choose(target,k)*(denom/choose(r,k));for(int j=1;j<r;j++)for(int i=0;i<j;i++)if(g.a[i]>>j&1){int k=ne++;em[i][j]=em[j][i]=E(1)<<k;ix[i][j]=ix[j][i]=k;inc[i]|=E(1)<<k;inc[j]|=E(1)<<k;}all=(E(1)<<ne)-1;for(int j=1;j<r;j++)for(int i=0;i<j;i++)if(em[i][j])co[ix[i][j]]=edges((g.a[i]|1u<<i)&(g.a[j]|1u<<j));ord.resize(ne);iota(ord.begin(),ord.end(),0);sort(ord.begin(),ord.end(),[&](int a,int b){int x=pop(co[a]),y=pop(co[b]);return x!=y?x<y:a<b;});}
 E edges(R v)const{E e=all;for(R z=((1u<<r)-1)&~v;z;z&=z-1)e&=~inc[__builtin_ctz(z)];return e;}
 int lower(E f)const{int z=0;for(int e:ord){if(!f)break;if(f>>e&1){z++;f&=~co[e];}}return z;}
 R far(int v,int d)const{R z=0;for(int i=0;i<r;i++)if(dist[v][i]>=d)z|=1u<<i;return z;}
 bool prepare(){if(lower(all)>s)return false;for(int u=0;u<r;u++){fill(dist[u],dist[u]+r,100);int q[MAX],head=0,tail=0;q[tail++]=u;dist[u][u]=0;while(head<tail){int v=q[head++];for(R z=g.a[v];z;z&=z-1){int w=__builtin_ctz(z);if(dist[u][w]==100){dist[u][w]=dist[u][v]+1;q[tail++]=w;}}}for(int v=0;v<r;v++)diam=max(diam,dist[u][v]);}if(r==target&&(diam>D||diam==100))return false;
 total=s*weights[0];for(int u=0;u<r;u++){E e=edges(g.a[u]|1u<<u);int b=s-lower(all&~e);I cap=weights[1]*(1+b+c2(b));total+=cap;rowCap[u]+=cap;for(int j=0;j<s&&b>0;j++)rowM[u]+=weights[1]*(1+min(j,b-1));tr.push_back({{u},{e},b,weights[1],{}});}
 vector<int> p;for(int u=0;u<r;u++){p={u};function<void(int)>go=[&](int v){int k=p.size();if(k>=2&&v>u){vector<E> cov;E e=0;for(int i=1;i<k;i++){E f=co[ix[p[i-1]][p[i]]];cov.push_back(f);e|=f;}E l=edges((g.a[u]|1u<<u)&far(v,k-1)),h=edges((g.a[v]|1u<<v)&far(u,k-1));cov.push_back(l);cov.push_back(h);e|=l|h;int b=s-lower(all&~e);I w=weights[k],cap=w*balanced(k+1,b+2);total+=cap;for(int x:p)rowCap[x]+=cap;if(b>0){I mi=0,me=0;for(int j=0;j<s;j++){mi+=w*balanced(k,2+min(j,b-1));me+=w*balanced(k,1+min(j,b-1));}for(int i=1;i<k;i++)edgeM[ix[p[i-1]][p[i]]]+=mi;endM[u][v]+=me;endM[v][u]+=me;}tr.push_back({p,move(cov),b,w,{}});}if(k==D+1)return;for(R z=g.a[v];z;z&=z-1){int w=__builtin_ctz(z);if(dist[u][w]==k){p.push_back(w);go(w);p.pop_back();}}};go(u);}
 if(total<goal*denom)return false;if(r==target)for(int u=0;u<r;u++)if(rowCap[u]<gap*denom)return false;return true;}
 bool has(R x,int u)const{return x>>u&1;}
 void genTypes(){types.clear();if(r<target)types.push_back({0,0,s*weights[0]});function<void(R,R,E)>go=[&](R m,R rest,E e){for(;rest;rest&=rest-1){int u=__builtin_ctz(rest);R z=m|1u<<u;E f=e;for(R w=m;w;w&=w-1)f|=em[u][__builtin_ctz(w)];I M=s*weights[0];for(R w=z;w;w&=w-1){int i=__builtin_ctz(w);M+=rowM[i];for(R y=w&(w-1);y;y&=y-1)M+=edgeM[ix[i][__builtin_ctz(y)]];for(int j=0;j<r;j++)if(endM[i][j]&&(z&~far(j,dist[i][j]))==0)M+=endM[i][j];}types.push_back({z,f,M});go(z,(rest&(rest-1))&g.a[u],f);}};go(0,(1u<<r)-1,0);}
 bool marginal(){genTypes();sort(types.begin(),types.end(),[](const Type&a,const Type&b){return a.M>b.M;});assert(!types.empty());I top=types[0].M,pen=0;E cover=0;for(int i=0;i<(int)types.size();){int j=i;while(j<(int)types.size()&&types[j].M==types[i].M){cover|=types[j].edges;j++;}if(j<(int)types.size())pen+=(types[i].M-types[j].M)*lower(all&~cover);i=j;}return r*weights[1]+top-(pen+s-1)/s>=goal*denom;}
 bool root(){return prepare()&&marginal();}
};
struct Solver{
 Half&H;int r,s,nt;vector<vector<int>> edgeTypes,mc;vector<int>count;vector<int>selected;unordered_map<E,int,Hash> memo;uint64_t nodes=0,leaves=0,ties=0;I K0,gap;
 Solver(Half&H):H(H),r(H.r),s(H.s),nt(H.types.size()),edgeTypes(H.ne),mc(H.ne),count(nt),K0(H.goal),gap(H.gap){for(int t=0;t<nt;t++){E e=H.types[t].edges;for(E z=e;z;z&=z-1)edgeTypes[bit(z)].push_back(t);R m=H.types[t].mask,possible=((1u<<r)-1)&~m;for(R z=m;z;z&=z-1)possible&=H.g.a[__builtin_ctz(z)];if(!possible)for(E z=e;z;z&=z-1)mc[bit(z)].push_back(t);}for(auto&tr:H.tr){int k=tr.p.size();tr.types.resize(k==1?1:k+1);for(int t=0;t<nt;t++){R m=H.types[t].mask;if(k==1){if(m>>tr.p[0]&1)tr.types[0].push_back(t);continue;}int cnt=0;for(int i=1;i<k;i++)if((m>>tr.p[i-1]&1)&&(m>>tr.p[i]&1)){tr.types[i-1].push_back(t);cnt++;}int u=tr.p.front(),v=tr.p.back();if((m>>u&1)&&!(m&~H.far(v,k-1))){tr.types[k-1].push_back(t);cnt++;}if((m>>v&1)&&!(m&~H.far(u,k-1))){tr.types[k].push_back(t);cnt++;}assert(cnt<=1);}}memo[0]=0;}
 int cover(E f){auto it=memo.find(f);if(it!=memo.end())return it->second;int e=bit(f);for(E z=f;z;z&=z-1){int k=bit(z);if(mc[k].size()<mc[e].size())e=k;}int best=100;for(int t:mc[e])best=min(best,1+cover(f&~H.types[t].edges));assert(best<100);memo[f]=best;return best;}
 I fillprod(vector<int> a,const vector<int>&up,int budget,int skip=-1){while(budget>0){int z=-1;for(int i=0;i<(int)a.size();i++)if(i!=skip&&a[i]<up[i]&&(z<0||a[i]<a[z]))z=i;if(z<0)break;a[z]++;budget--;}I p=1;for(int i=0;i<(int)a.size();i++)if(i!=skip)p*=a[i];return p;}
 bool filter(E f,int rem,vector<char>&allow){E allA=0;for(int t=0;t<nt;t++)if(allow[t])allA|=H.types[t].edges;if((f&~allA)||cover(f)>rem)return false;
 I sum=s,rows[MAX]{};vector<I>old(nt,1),future(nt,1),avg(nt,rem);I base=s-rem+r; // base overwritten by row/trace polynomial; column singletons chosen only.
 base=s-rem;
 for(auto&tr:H.tr){int k=tr.p.size(),z=tr.types.size();vector<int>a(z),up(z),lo(z);vector<E>cov(z);E marked=0;for(int i=0;i<z;i++){a[i]=(k>1&&i>=k-1)?1:0;for(int t:tr.types[i]){a[i]+=count[t];if(allow[t])cov[i]|=H.types[t].edges;}marked|=cov[i];}int b=rem-cover(f&~marked);
  for(int i=0;i<z;i++){bool avail=false;for(int t:tr.types[i])if(allow[t]){avail=true;break;}up[i]=a[i]+(avail?min(b,rem-cover(f&~cov[i])):0);}
  if(k==1){int d=a[0]+up[0]-a[0];I v=1+d+c2(d);sum+=v;rows[tr.p[0]]+=v;base+=1+a[0]+c2(a[0]);I av=0;for(int j=0;j<rem;j++)av+=1+a[0]+min(j,max(0,up[0]-a[0]-1));for(int t:tr.types[0]){old[t]+=d;if(allow[t]&&up[0]>a[0]){future[t]+=d;avg[t]+=av;}}}
  else{I v=fillprod(a,up,b);sum+=v;for(int u:tr.p)rows[u]+=v;base+=fillprod(a,a,0);for(int i=0;i<z;i++){I ex=fillprod(a,up,b,i),fu=b>0&&up[i]>a[i]?fillprod(a,up,b-1,i):0,av=0;if(fu)for(int j=0;j<rem;j++)av+=fillprod(a,up,min(j,b-1),i);for(int t:tr.types[i]){old[t]+=ex;if(allow[t]){future[t]+=fu;avg[t]+=av;}}}}
 }
 if(sum<K0)return false;for(int u=0;u<r;u++)if(rows[u]<gap)return false;for(int t=0;t<nt;t++){if(count[t]&&old[t]<gap)return false;if(allow[t]&&future[t]<gap)allow[t]=0;}
 allA=0;vector<int>ord;for(int t=0;t<nt;t++)if(allow[t]){allA|=H.types[t].edges;ord.push_back(t);}if((f&~allA)||(rem&&ord.empty()))return false;if(!rem)return true;
 sort(ord.begin(),ord.end(),[&](int i,int j){return avg[i]>avg[j];});I top=avg[ord[0]],pen=0;E cov=0;for(int i=0;i<(int)ord.size();){int j=i;while(j<(int)ord.size()&&avg[ord[j]]==avg[ord[i]]){cov|=H.types[ord[j]].edges;j++;}if(j<(int)ord.size())pen+=(avg[ord[i]]-avg[ord[j]])*cover(f&~cov);i=j;}
 return base+top-(pen+rem-1)/rem>=K0;}
 void leaf(){leaves++;int n=r+s;vector<uint64_t>a(n);for(int j=0;j<s;j++){R m=H.types[selected[j]].mask;for(R z=m;z;z&=z-1){int i=__builtin_ctz(z);a[i]|=uint64_t(1)<<(r+j);a[r+j]|=uint64_t(1)<<i;}}I score=n;bool can=false;auto w=canonical(n);for(int u=0;u<n;u++){vector<int>d(n,-1),q={u};vector<I>c(n);d[u]=0;c[u]=1;for(int h=0;h<(int)q.size();h++){int v=q[h];for(uint64_t z=a[v];z;z&=z-1){int j=__builtin_ctzll(z);if(d[j]<0){d[j]=d[v]+1;q.push_back(j);}if(d[j]==d[v]+1)c[j]+=c[v];}}assert((int)q.size()==n);for(int j=u+1;j<n;j++)score+=c[j];vector<int>width(*max_element(d.begin(),d.end())+1);for(int j:d)width[j]++;if(width==w){bool ok=true;for(int j=0;j<n;j++)if(__builtin_popcountll(a[j])!=(d[j]?width[d[j]-1]:0)+(d[j]+1<(int)width.size()?width[d[j]+1]:0)){ok=false;break;}can|=ok;}}
 if(score>=K0){if(score!=K0||!can){cerr<<"COUNTEREXAMPLE "<<score<<" "<<K0<<endl;abort();}ties++;}}
 void dfs(E f,int rem,vector<char>allow){nodes++;if(!rem){if(!f)leaf();return;}if(!filter(f,rem,allow))return;vector<int>cand;if(f){int best=nt+1,e0=-1;for(E z=f;z;z&=z-1){int e=bit(z),k=0;for(int t:edgeTypes[e])k+=allow[t];if(k<best){best=k;e0=e;}}assert(e0>=0);for(int t:edgeTypes[e0])if(allow[t])cand.push_back(t);}else for(int t=0;t<nt;t++)if(allow[t])cand.push_back(t);for(int t:cand){selected.push_back(t);count[t]++;dfs(f&~H.types[t].edges,rem-1,allow);count[t]--;selected.pop_back();allow[t]=0;}}
};
int main(int argc,char**argv){assert(argc>=4);int n=atoi(argv[1]),r=atoi(argv[2]),D=atoi(argv[3]),s=n-r;assert(r<=s&&r<=MAX&&D<r);if(D==0){assert(r>1||I(n)+s+c2(s)<K(n));cout<<n<<" "<<r<<" SKIP width"<<endl;return 0;}int m=min(r,D+1);auto candidates=baseGraphs(m);I goal=K(n),gap=K(n)-K(n-1);for(int q=m;q<=r;q++){vector<E>ret;for(E e:candidates){Half h(Graph(q,e),s,D,r,goal,gap);if(h.root())ret.push_back(e);}cout<<n<<" "<<r<<" q="<<q<<" tested="<<candidates.size()<<" retained="<<ret.size()<<endl;if(q==r){uint64_t nodes=0,leaves=0,ties=0;for(E e:ret){Half h(Graph(r,e),s,D,r,goal,gap);assert(h.root());Solver sol(h);sol.dfs(h.all,s,vector<char>(sol.nt,1));nodes+=sol.nodes;leaves+=sol.leaves;ties+=sol.ties;}cout<<n<<" "<<r<<" PASS H="<<ret.size()<<" nodes="<<nodes<<" leaves="<<leaves<<" ties="<<ties<<endl;break;}unordered_set<E,Hash>seen;for(E e:ret){Graph g(q,e);for(R b=0;b<(1u<<q);b++){Graph h=g.extend(b);auto z=canon(h);seen.insert(z.key);}}candidates.assign(seen.begin(),seen.end());sort(candidates.begin(),candidates.end());}}
