// Golden quartic: three full-core adjacent insertions after four deletions.
#include <bits/stdc++.h>
using namespace std;using U=uint32_t;using L=int64_t;using H=uint64_t;
struct V{L a=0,b=0,c=0,d=0;V operator+(V v)const{return {a+v.a,b+v.b,c+v.c,d+v.d};}V operator-(V v)const{return {a-v.a,b-v.b,c-v.c,d-v.d};}V operator-()const{return {-a,-b,-c,-d};}V&operator+=(V v){a+=v.a;b+=v.b;c+=v.c;d+=v.d;return *this;}bool operator==(V v)const{return a==v.a&&b==v.b&&c==v.c&&d==v.d;}V x()const{return {-d,a,b-3*d,c};}V invx()const{return {b,c-3*a,d,-a};}L get(int j)const{return j==0?a:j==1?b:j==2?c:d;}};
const array<U,27>A={38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356};
constexpr H K0=0x9e3779b97f4a7c15ULL,K1=0xbf58476d1ce4e5b9ULL,K2=0x94d049bb133111ebULL,K3=0xd6e8feb86659fd93ULL;
H key(V v){return H(v.a)*K0+H(v.b)*K1+H(v.c)*K2+H(v.d)*K3;}H mix(H a){a^=a>>30;a*=K1;a^=a>>27;a*=K2;return a^(a>>31);}int pc(U s){return __builtin_popcount(s);}int lo(U s){return __builtin_ctz(s);}V B[28][28];
using D=array<L,4>;L dot(D w,V v){return w[0]*v.a+w[1]*v.b+w[2]*v.c+w[3]*v.d;}
vector<D> dirs={{1,0,0,0},{0,1,0,0},{0,0,1,0},{0,0,0,1},{1000,0,-382,0},{0,1000,0,-382},{1000,0,-2618,0},{0,1000,0,-2618},
{1000,618,-382,-236},{1000,-618,-382,236},{618,1000,-236,-382},{618,-1000,-236,382},{1618,618,-618,-236},{1618,-618,-618,236},
{1000,236,-382,-90},{1000,-236,-382,90},{236,1000,-90,-382},{236,-1000,-90,382},{1000,1618,-2618,-4236},{1000,-1618,-2618,4236}};
struct Base{int r,m;U del;vector<int> core,ext;vector<U> adj,col,cl;vector<int> deg;vector<V> p;
 Base(U del):del(del){for(int i=0;i<27;i++)if(!(del>>i&1))(i<14?core:ext).push_back(i);r=core.size();m=ext.size();U N=1u<<m;adj.resize(m);col.resize(r);for(int i=0;i<m;i++)for(int j=0;j<m;j++)if(A[ext[i]]>>ext[j]&1)adj[i]|=1u<<j;for(int i=0;i<r;i++)for(int j=0;j<m;j++)if(A[core[i]]>>ext[j]&1)col[i]|=1u<<j;
 cl.push_back(0);function<void(U,U)> rec=[&](U s,U t){while(s){U b=s&-s;s-=b;cl.push_back(t|b);rec(s&adj[lo(b)],t|b);}};rec(N-1,0);p.resize(N);for(U t:cl){int d=0;for(U c:col)if((c&t)==t)d++;deg.push_back(d);p[t]=B[pc(t)][d];}for(U b=1;b<N;b<<=1)for(U s=0;s<N;s+=2*b)for(U i=s;i<s+b;i++)p[i+b]+=p[i];}
 void witness(U a,U b,U c){int n=26;vector<U> g(n);for(int i=0;i<r+3;i++)g[i]=((1u<<(r+3))-1)^(1u<<i);for(int i=0;i<r+3;i++){U u=i<r?col[i]:i==r?a:i==r+1?b:c;g[i]|=u<<(r+3);for(int j=0;j<m;j++)if(u>>j&1)g[r+3+j]|=1u<<i;}for(int i=0;i<m;i++)g[r+3+i]|=adj[i]<<(r+3);cout<<"FOUND del="<<del<<" r="<<r+3<<" masks=[";for(int i=0;i<n;i++)cout<<(i?",":"")<<g[i];cout<<"]\n";cout.flush();}
};
struct Stats{H bases=0,clique_cut=0,closure_cut=0,global_cut=0,first_total=0,first_cut=0,second_cut=0,intersections=0,inter_cut=0,queries=0,hits=0,exact=0;void add(Stats s){bases+=s.bases;clique_cut+=s.clique_cut;closure_cut+=s.closure_cut;global_cut+=s.global_cut;first_total+=s.first_total;first_cut+=s.first_cut;second_cut+=s.second_cut;intersections+=s.intersections;inter_cut+=s.inter_cut;queries+=s.queries;hits+=s.hits;exact+=s.exact;}void print(){cout<<"bases="<<bases<<" clique_cut="<<clique_cut<<" closure_cut="<<closure_cut<<" global_cut="<<global_cut<<" first_total="<<first_total<<" first_cut="<<first_cut<<" second_cut="<<second_cut<<" intersections="<<intersections<<" inter_cut="<<inter_cut<<" queries="<<queries<<" hits="<<hits<<" exact="<<exact;}};
// Relax each exterior clique's number of added common neighbors independently.
bool clique_cut(Base const& b){for(D w:dirs){L mn=0,mx=0;for(int i=0;i<b.cl.size();i++){U s=b.cl[i];int d=b.deg[i],j=pc(s);if(!s){L z=dot(w,B[0][d+3]);mn+=z;mx+=z;continue;}L a=dot(w,B[j][d]),l=a,h=a;for(int k=1;k<=3;k++){a=dot(w,B[j][d+k]);l=min(l,a);h=max(h,a);}mn+=l;mx+=h;}if(mn>0||mx<0)return true;}return false;}

struct Flow{struct E{int to,rev;L cap;};vector<vector<E>> g;vector<int> level,it;Flow(int n):g(n),level(n),it(n){}void edge(int u,int v,L c){g[u].push_back({v,(int)g[v].size(),c});g[v].push_back({u,(int)g[u].size()-1,0});}bool bfs(int s,int t){fill(level.begin(),level.end(),-1);queue<int>q;q.push(s);level[s]=0;while(!q.empty()){int u=q.front();q.pop();for(auto e:g[u])if(e.cap>0&&level[e.to]<0){level[e.to]=level[u]+1;q.push(e.to);}}return level[t]>=0;}L dfs(int u,int t,L f){if(u==t)return f;for(int &i=it[u];i<g[u].size();i++){auto&e=g[u][i];if(e.cap>0&&level[e.to]==level[u]+1){L z=dfs(e.to,t,min(f,e.cap));if(z){e.cap-=z;g[e.to][e.rev].cap+=z;return z;}}}return 0;}L solve(int s,int t){L ans=0;while(bfs(s,t)){fill(it.begin(),it.end(),0);while(L f=dfs(s,t,LLONG_MAX/4))ans+=f;}return ans;}};
struct Closure{int n;V base;vector<V> wt;vector<pair<int,int>> implication;
 Closure(Base const& b){n=3*(b.cl.size()-1);base=B[0][b.r+3];wt.resize(n);vector<int> ids(1u<<b.m,-1);for(int i=1;i<b.cl.size();i++)ids[b.cl[i]]=i-1;
  for(int i=1;i<b.cl.size();i++){U s=b.cl[i];int d=b.deg[i],j=pc(s),id=3*(i-1);base+=B[j][d];for(int k=0;k<3;k++){wt[id+k]=B[j][d+k+1]-B[j][d+k];if(k)implication.push_back({id+k,id+k-1});for(U t=s;t;t&=t-1){U sub=s^(t&-t);if(sub){assert(ids[sub]>=0);implication.push_back({id+k,3*ids[sub]+k});}}}}
 }
 V minimum(D w){vector<L> v(n);L inf=1;for(int i=0;i<n;i++){v[i]=dot(w,wt[i]);inf+=llabs(v[i]);}Flow f(n+2);for(int i=0;i<n;i++){if(v[i]<0)f.edge(n,i,-v[i]);else if(v[i]>0)f.edge(i,n+1,v[i]);}for(auto [a,b]:implication)f.edge(a,b,inf);L flow=f.solve(n,n+1); // residual reachability gives min closure
  vector<char> seen(n+2);queue<int>q;q.push(n);seen[n]=1;while(!q.empty()){int i=q.front();q.pop();for(auto e:f.g[i])if(e.cap>0&&!seen[e.to]){seen[e.to]=1;q.push(e.to);}}
  V res=base;L neg=0;for(int i=0;i<n;i++){if(seen[i])res+=wt[i];if(v[i]<0)neg-=v[i];}for(auto [a,b]:implication)assert(!seen[a]||seen[b]);assert(dot(w,res)==dot(w,base)-neg+flow);return res;
 }
};
// Exact separating support. Optional adaptive proposed directions are always
// checked using integer max-flow; floating point only proposes, never certifies.
bool closure_cut(Base const& b,bool adapt=true){Closure c(b);for(D w:dirs){if(dot(w,c.minimum(w))>0)return true;for(auto&x:w)x=-x;if(dot(w,c.minimum(w))>0)return true;}
 if(!adapt)return false;
 // Scale the two complex embeddings comparably. Work in transformed Euclidean coordinates.
 const double t=.3819660112501051,T=2.618033988749895,small=.02;
 auto embed=[&](V v){return array<double,4>{v.a-t*v.c,v.b-t*v.d,small*(v.a-T*v.c),small*(v.b-T*v.d)};};
 auto v=embed(c.minimum({1,0,0,0}));
 for(int it=0;it<32;it++){
  array<double,4> wr={v[0]+small*v[2],v[1]+small*v[3],-t*v[0]-small*T*v[2],-t*v[1]-small*T*v[3]};double m=0;for(auto x:wr)m=max(m,abs(x));if(m<1e-10)return false;D w;for(int k=0;k<4;k++)w[k]=llround(10000*wr[k]/m);
  V p=c.minimum(w);if(dot(w,p)>0)return true;auto y=embed(p);double den=0,num=0;for(int k=0;k<4;k++){double d=y[k]-v[k];den+=d*d;num-=v[k]*d;}if(den<1e-20)return false;double step=clamp(num/den,0.,1.);if(step<1e-8)return false;for(int k=0;k<4;k++)v[k]+=step*(y[k]-v[k]);
 }
 return false;
}
// Coarse first-column support from suffix extrema and submask extrema.
vector<U> first_candidates(Base const& b,Stats& st){U N=b.p.size();V target=(-b.p.back()).invx();vector<char> good(N,1);vector<L> p(N),xp(N),x2p(N),smin(N),smax(N),xmin(N),xmax(N),ymin(N),ymax(N);
 for(D w:dirs){for(U a=0;a<N;a++){p[a]=dot(w,b.p[a]);xp[a]=dot(w,b.p[a].x());x2p[a]=dot(w,b.p[a].x().x());}L l=*min_element(xp.begin(),xp.end()),h=*max_element(xp.begin(),xp.end());smin[N-1]=smax[N-1]=p[N-1];for(int a=N-2;a>=0;a--){smin[a]=min(smin[a+1],p[a]);smax[a]=max(smax[a+1],p[a]);}xmin=xmax=xp;ymin=ymax=x2p;for(U bit=1;bit<N;bit<<=1)for(U a=0;a<N;a++)if(a&bit){xmin[a]=min(xmin[a],xmin[a^bit]);xmax[a]=max(xmax[a],xmax[a^bit]);ymin[a]=min(ymin[a],ymin[a^bit]);ymax[a]=max(ymax[a],ymax[a^bit]);}
  L t=dot(w,target);for(U a=0;a<N;a++)if(good[a]){L lo=p[a]+2*smin[a]+2*xmin[a]+l+ymin[a],hi=p[a]+2*smax[a]+2*xmax[a]+h+ymax[a];if(t<lo||t>hi)good[a]=0;}
 }
 vector<U> out;for(U a=0;a<N;a++)if(good[a])out.push_back(a);st.first_total+=N;st.first_cut+=N-out.size();return out;
}
// Given the minimum first neighborhood a, exact two-column join in modified base.
bool finish(Base& b,U a,Stats& st){U N=b.p.size(),cap=4*N,mask=cap-1;vector<V> q(N),xq(N);V target=(-b.p.back()).invx()-b.p[a];
 for(U s=0;s<N;s++){q[s]=b.p[s]+b.p[s&a].x();xq[s]=q[s].x();}
 for(D w:dirs){L mn=LLONG_MAX,mx=LLONG_MIN,l=LLONG_MAX,h=LLONG_MIN;for(U s=0;s<N;s++){L v=dot(w,xq[s]);l=min(l,v);h=max(h,v);if(s>=a){v=dot(w,q[s]);mn=min(mn,v);mx=max(mx,v);}}L t=dot(w,target);if(t<2*mn+l||t>2*mx+h){st.second_cut++;return false;}}
 // Coordinate extrema of q(S) over S containing I and S>=a.
 vector<array<L,4>> mn(N),mx(N);const L INF=(1LL<<55);for(U s=0;s<N;s++)for(int k=0;k<4;k++){mn[s][k]=s>=a?q[s].get(k):INF;mx[s][k]=s>=a?q[s].get(k):-INF;}
 for(U bit=1;bit<N;bit<<=1)for(U s=0;s<N;s+=2*bit)for(U i=s;i<s+bit;i++)for(int k=0;k<4;k++){mn[i][k]=min(mn[i][k],mn[i+bit][k]);mx[i][k]=max(mx[i][k],mx[i+bit][k]);}
 vector<int> tab(cap,-1);vector<H> keys(N);for(U s=a;s<N;s++){keys[s]=key(q[s]);U h=mix(keys[s])&mask;while(tab[h]>=0)h=(h+1)&mask;tab[h]=s;}
 for(U i=0;i<N;i++){st.intersections++;V t=target-xq[i];bool ok=true;for(int k=0;k<4;k++)if(t.get(k)<2*mn[i][k]||t.get(k)>2*mx[i][k])ok=false;if(!ok){st.inter_cut++;continue;}U other=(N-1)^i;H kt=key(t);
  for(U z=other;;z=(z-1)&other){U u=z|i;if(u>=a){V need=t-q[u];ok=true;for(int k=0;k<4;k++)if(need.get(k)<mn[i][k]||need.get(k)>mx[i][k])ok=false;if(ok){H k=kt-keys[u];U h=mix(k)&mask;st.queries++;while(tab[h]>=0){U v=tab[h];if(keys[v]==k){st.hits++;if(v>=u&&(u&v)==i&&q[v]==need){st.exact++;V full=b.p.back()+b.p[a].x()+b.p[u].x()+b.p[v].x()+b.p[a&u].x().x()+b.p[a&v].x().x()+b.p[u&v].x().x()+b.p[a&u&v].x().x().x();if(!(full==V{}))abort();b.witness(a,u,v);return true;}}h=(h+1)&mask;}}}if(!z)break;}
 }
 return false;
}
int main(int argc,char**argv){B[0][0]={1,0,0,0};for(int p=1;p<28;p++)B[0][p]=B[0][p-1]+B[0][p-1].x();for(int j=1;j<28;j++)for(int p=0;p+j<28;p++)B[j][p]=B[j-1][p].x();for(int i=0;i<27;i++){assert(!(A[i]>>i&1));for(int j=0;j<27;j++)assert((A[i]>>j&1)==(A[j]>>i&1));for(int j=0;j<14;j++)if(i<14&&i!=j)assert(A[i]>>j&1);}int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):17550;bool pre=argc>3&&string(argv[3])=="pre";int idx=0;Stats total;for(int i=0;i<27;i++)for(int j=i+1;j<27;j++)for(int k=j+1;k<27;k++)for(int l=k+1;l<27;l++,idx++)if(idx>=start&&idx<end){U del=(1u<<i)|(1u<<j)|(1u<<k)|(1u<<l);Base b(del);Stats st;st.bases++;if(clique_cut(b))st.clique_cut++;else if(closure_cut(b))st.closure_cut++;else{auto as=first_candidates(b,st);if(as.empty())st.global_cut++;else if(pre){cout<<"SURVIVE "<<idx<<" "<<del<<" "<<b.r<<" "<<b.m<<" "<<as.size()<<"\n";}else for(U a:as)if(finish(b,a,st))return 1;}
 total.add(st);if(idx%100==99||idx==end-1){cout<<"through="<<idx<<" ";total.print();cout<<"\n";cout.flush();}
 }cout<<(pre?"PREFILTER PASS ":"EXHAUST PASS ");total.print();cout<<"\n";
}
