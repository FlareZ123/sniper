// Agent4 exact ordered-palette arrangement; no floating-point arithmetic.
// This implementation uses symbolic vertex-form clique packing rather than
// scanning feasible author patterns at each flat. It stops at packing size 3.
// Modes: full (unconditional); dense (single-clique normalized-diameter check);
// anchor (conditional only on dense checks for all 2t-3 <= u <= 3t-8);
// hyper (same anchor premise, closure by four-term palette equalities).
// Every int64 output is guarded before conversion; any overflow aborts the run.
#include <bits/stdc++.h>
using namespace std; using I=long long; using W=__int128_t;
using Vec=vector<I>; using Mat=vector<Vec>;
I checked(W v){if(v<LLONG_MIN+1||v>LLONG_MAX)throw runtime_error("integer overflow");return (I)v;}
I mul(I a,I b){return checked((W)a*b);}
I g128(W a,W b){if(a<0)a=-a;if(b<0)b=-b;while(b){W t=a%b;a=b;b=t;}return checked(a);}
int piv(const Vec &v){for(int i=0;i<(int)v.size();i++)if(v[i])return i;return -1;}
Vec eliminate(const Vec &a,const Vec &b,int i){ // a - multiple of b, primitive normalized
 int n=a.size();vector<W> v(n);W g=0;for(int j=0;j<n;j++){v[j]=(W)b[i]*a[j]-(W)a[i]*b[j];W u=v[j];if(u<0)u=-u;while(u){W z=g%u;g=u;u=z;}}
 if(!g)return {};int sign=1;for(auto u:v)if(u){if(u<0)sign=-1;break;}
 Vec r(n);for(int j=0;j<n;j++)r[j]=checked(sign*(v[j]/g));return r;
}
Vec norm(Vec a){I g=0;for(I x:a)g=std::gcd(g,abs(x));if(!g)return {};if(a[piv(a)]<0)g=-g;for(auto &x:a)x/=g;return a;}
Vec reduce(Vec a,const Mat&R){for(auto &b:R){int i=piv(b);if(a[i]){a=eliminate(a,b,i);if(a.empty())return a;}}return norm(move(a));}
bool add(Mat&R,Vec a){a=reduce(move(a),R);if(a.empty())return false;int i=piv(a);for(auto &b:R)if(b[i])b=eliminate(b,a,i);auto it=lower_bound(R.begin(),R.end(),i,[](const Vec&v,int x){return piv(v)<x;});R.insert(it,move(a));return true;}
Vec freecols(const Mat&R,int n){Vec f;int j=0;for(int i=0;i<n;i++)if(j<(int)R.size()&&piv(R[j])==i)j++;else f.push_back(i);return f;}
Mat inequalities(const Mat&R,int n){Vec fs=freecols(R,n);int d=fs.size();Mat A(n,Vec(d));int i=0;for(auto &v:R){int p=piv(v);for(int j=0;j<d;j++)A[p][j]=-v[fs[j]];}for(int j=0;j<d;j++)A[fs[j]][j]=1;return A;}
I lcmcheck(I a,I b){return mul(a/std::gcd(a,b),b);}
Vec nullvec(const Mat&R,int n){if((int)R.size()!=n-1)return {};auto f=freecols(R,n);int j=f[0];I L=1;for(auto &r:R)L=lcmcheck(L,r[piv(r)]);Vec a(n);a[j]=L;for(auto &r:R){int i=piv(r);a[i]=mul(-r[j],L/r[i]);}return a;}
W dot(const Vec&a,const Vec&b){W r=0;for(int i=0;i<(int)a.size();i++){W term=(W)a[i]*b[i],next;if(__builtin_add_overflow(r,term,&next))throw runtime_error("dot overflow");r=next;}return r;}
// Returns an integer free-coordinate vector making all palette gaps strictly positive, or empty.
Vec positive(const Mat&R,int n){int d=n-R.size();if(d<=0)return {};Mat A=inequalities(R,n);Vec ones(d,1);bool all=true;for(auto&a:A){if(none_of(a.begin(),a.end(),[](I x){return x>0;}))return {};if(dot(a,ones)<=0)all=false;}if(all)return ones;
 // Extreme rays of pointed cone A z>=0: rank d-1 independent active constraints. Sum rays until every inequality is strict.
 Vec out(d);vector<bool> cover(n,false);int nc=0;bool done=false;Mat M;
 function<void(int)> rec=[&](int i){if(done)return;if((int)M.size()==d-1){Vec z=nullvec(M,d);if(z.empty())return;int sign=0;vector<W> values(n);for(int j=0;j<n;j++){values[j]=dot(A[j],z);if(values[j]){int s=values[j]>0?1:-1;if(sign&&sign!=s)return;sign=s;}}if(!sign)return;bool fresh=false;for(int j=0;j<n;j++)if(values[j]&&!cover[j]){cover[j]=true;nc++;fresh=true;}if(fresh){for(int j=0;j<d;j++)out[j]=checked((W)out[j]+(W)sign*z[j]);if(nc==n)done=true;}return;}
  int need=d-1-M.size();for(int j=i;j<=n-need&&!done;j++){Mat save=M;if(add(M,A[j]))rec(j+1);M=move(save);}
 };rec(0);if(!done)return {};for(auto&a:A)if(dot(a,out)<=0)throw runtime_error("invalid positive ray");return out;
}
struct Hash{size_t operator()(const Vec&v)const{size_t h=0x9e3779b97f4a7c15ULL;for(I x:v){h^=std::hash<I>{}(x)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);}return h;}};
struct MHash{size_t operator()(const Mat&R)const{size_t h=0x517cc1b727220a95ULL;for(auto &a:R)h^=Hash{}(a)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
Vec plusv(const Vec&a,const Vec&b,int s=1){Vec v(a.size());for(int i=0;i<(int)a.size();i++)v[i]=checked((W)a[i]+(W)s*b[i]);return v;}
Vec scale(Vec a,int s){for(auto&x:a)x=mul(x,s);return a;}
struct Flat{Mat R;Vec w;};
int main(int argc,char**argv){
 if(argc!=4)throw runtime_error("usage: cluster_agent4 full|dense|anchor|hyper t s");
 string mode=argv[1];int t=atoi(argv[2]),s=atoi(argv[3]),n=s-1;
 if(t<5||s<2*t-3||s>30)throw runtime_error("unsupported parameters");
 bool dense=mode=="dense", anchored=mode=="anchor"||mode=="hyper", hyper=mode=="hyper";
 if(!dense&&!anchored&&mode!="full")throw runtime_error("unknown mode");
 if(anchored&&(t<8||s<3*t-7||s>3*t-5))throw runtime_error("anchor range; separately certify dense mode for all smaller exact palettes");

 vector<pair<int,int>> E;int ix[32][32];for(int i=0;i<t;i++)for(int j=i+1;j<t;j++){ix[i][j]=E.size();E.push_back({i,j});}int m=E.size();vector<vector<int>>pred(m);for(int i=0;i<m;i++)for(int j=0;j<i;j++)if(E[j].first<=E[i].first&&E[j].second<=E[i].second)pred[i].push_back(j);
 vector<Vec>P(s,Vec(n));for(int i=0;i<s;i++)for(int j=0;j<i;j++)P[i][j]=1;
 unordered_map<Mat,int,MHash> seen;vector<Flat> flats;set<Mat> anchors;vector<int> vals(m);long long leaves=0,feas=0,pruned=0;Mat R;
 auto put=[&](const Mat&R,Vec w){if(w.empty())return false;auto it=seen.find(R);if(it!=seen.end())return false;int i=flats.size();seen.emplace(R,i);flats.push_back({R,move(w)});return true;};
 function<void(int)> rec=[&](int i){if(i==m){
   uint32_t mask=0;for(int v:vals)mask|=1u<<v;int used=__builtin_popcount(mask);
   if(dense&&used!=s)return;
   if(hyper&&used<3*t-7)return;
   leaves++;auto w=positive(R,n);if(w.empty())return;feas++;
   if(dense){
    if(w.size()!=1)throw runtime_error("nonrigid shape in dense mode");
    Vec g=nullvec(R,n);if(g.empty())throw runtime_error("missing ray");
    if(g[0]<0)for(auto&x:g)x=-x;Vec p(s);
    for(int j=0;j<n;j++){if(g[j]<=0)throw runtime_error("negative gap");p[j+1]=checked((W)p[j]+g[j]);}
    Vec x(t);x[0]=checked((W)p[vals[ix[0][1]]]+p[vals[ix[0][2]]]-p[vals[ix[1][2]]]);
    for(int j=1;j<t;j++)x[j]=checked((W)2*p[vals[ix[0][j]]]-x[0]);
    I D=0;for(int j=1;j<t;j++)D=std::gcd(D,checked((W)x[j]-x[0]));
    I ell=checked((W)x.back()-x.front())/D;
    if(s<ell+t-2)throw runtime_error("nondense shape");
   }
   if(anchored&&used>=3*t-7)anchors.insert(R);
   put(R,move(w));return;
  }if(hyper){uint32_t used=0;for(int j=0;j<i;j++)used|=1u<<vals[j];if(__builtin_popcount(used)+m-i<3*t-7){pruned++;return;}}auto [a,b]=E[i];int lo=0;for(int j:pred[i])lo=max(lo,vals[j]+1);int hi=s-1-(t-2-a+t-1-b);for(int v=lo;v<=hi;v++){vals[i]=v;if(a==0||(a==1&&b==2)){rec(i+1);continue;}
  Vec f=P[vals[ix[0][a]]];f=plusv(f,P[vals[ix[0][b]]]);f=plusv(f,P[vals[ix[0][1]]],-1);f=plusv(f,P[vals[ix[0][2]]],-1);f=plusv(f,P[vals[ix[1][2]]]);f=plusv(f,P[v],-1);
  Mat save=R;add(R,move(f));bool bad=R.size()==(size_t)n;for(auto&row:R)if(all_of(row.begin(),row.end(),[](I x){return x>=0;})){bad=true;break;}if(!bad)rec(i+1);else pruned++;R=move(save);
 }};rec(0);int B=flats.size();map<int,int>dim;for(auto&f:flats)dim[n-f.R.size()]++;cerr<<"BASE leaves "<<leaves<<" feasible "<<feas<<" flats "<<B<<" pruned branches "<<pruned<<" dimensions";for(auto [d,k]:dim)cerr<<" "<<d<<":"<<k;cerr<<"\n";
 if(dense){cout<<"DENSE EXACT t="<<t<<" s="<<s<<" feasible="<<feas<<" flats="<<B<<"\n";return 0;}
 // palette coefficients in integer common scale; not actual gaps unless evaluated against positive free coordinates.
 auto palette=[&](const Mat&R){auto A=inequalities(R,n);I L=1;for(auto&row:R)L=lcmcheck(L,row[piv(row)]);Vec denom(n,1);for(auto&row:R)denom[piv(row)]=row[piv(row)];int d=n-R.size();Mat Q(s,Vec(d));for(int i=0;i<n;i++){Q[i+1]=Q[i];for(int j=0;j<d;j++)Q[i+1][j]=checked((W)Q[i][j]+(W)A[i][j]*(L/denom[i]));}return Q;};
 // For joins, restrict each base's defining rows to free coordinates of the current flat.
 // Precompute scaled kernel coordinate matrix K.
 auto kernel=[&](const Mat&R){Mat A=inequalities(R,n);I L=1;for(auto&row:R)L=lcmcheck(L,row[piv(row)]);Vec den(n,1);for(auto&row:R)den[piv(row)]=row[piv(row)];for(int i=0;i<n;i++)for(auto&x:A[i])x=mul(x,L/den[i]);return A;};
 // For a flat, enumerate all possible ordered-minimum vertices from palette triangles and possible neighbors; find all t-cliques using exact symbolic forms.
 long long maxcliques=0,checkedflats=0;int best=0;map<int,long long>hist;
 auto checkflat=[&](const Flat&f){Mat Q=palette(f.R);int d=f.w.size();unordered_set<Vec,Hash>pal;for(auto&a:Q)pal.insert(scale(a,2));unordered_set<Vec,Hash> xs;for(int i=0;i<s;i++)for(int j=i+1;j<s;j++)for(int k=j+1;k<s;k++)xs.insert(plusv(plusv(Q[i],Q[j]),Q[k],-1));
  auto less=[&](const Vec&a,const Vec&b){W x=dot(a,f.w),y=dot(b,f.w);if(x!=y)return x<y;return a<b;};
  unordered_map<Vec,int,Hash> id;vector<Vec> labels;vector<vector<int>>cliques;
  auto getid=[&](const Vec&v){auto it=id.find(v);if(it!=id.end())return it->second;int u=labels.size();id.emplace(v,u);labels.push_back(v);return u;};
  for(const Vec &x:xs){vector<Vec> ys;for(auto&q:Q){Vec y=plusv(scale(q,2),x,-1);if(less(x,y))ys.push_back(move(y));}int h=ys.size();if(h<t-1)continue;vector<uint32_t>adj(h);for(int i=0;i<h;i++)for(int j=i+1;j<h;j++)if(pal.count(plusv(ys[i],ys[j]))){adj[i]|=1u<<j;adj[j]|=1u<<i;}
   vector<int> chosen;function<void(uint32_t,int)>dfs=[&](uint32_t mask,int need){if(!need){vector<int>C{getid(x)};for(int i:chosen)C.push_back(getid(ys[i]));sort(C.begin(),C.end());cliques.push_back(move(C));return;}while(__builtin_popcount(mask)>=need){int i=__builtin_ctz(mask);mask&=mask-1;chosen.push_back(i);dfs(mask&adj[i],need-1);chosen.pop_back();}};dfs((1u<<h)-1,t-1);
  }
  sort(cliques.begin(),cliques.end());cliques.erase(unique(cliques.begin(),cliques.end()),cliques.end());maxcliques=max(maxcliques,(long long)cliques.size());int K=cliques.size();vector<vector<int>> good(K);auto disjoint=[&](const vector<int>&a,const vector<int>&b){int i=0,j=0;while(i<t&&j<t){if(a[i]==b[j])return false;if(a[i]<b[j])i++;else j++;}return true;};vector<int> sol;if(K)sol={0};for(int i=0;i<K;i++)for(int j=i+1;j<K;j++)if(disjoint(cliques[i],cliques[j])){good[i].push_back(j);if(sol.size()<2)sol={i,j};for(int k:good[i])if(k<j&&disjoint(cliques[k],cliques[j])){sol={i,k,j};goto found;}}found:;
  hist[sol.size()]++;checkedflats++;if((int)sol.size()>best){best=sol.size();cerr<<"NEW "<<best<<" dim "<<d<<" cliques "<<K<<" flat "<<checkedflats<<"\n";for(int i:sol){cerr<<" clique";for(int j:cliques[i]){cerr<<" [";for(I a:labels[j])cerr<<a<<",";cerr<<"]";}cerr<<"\n";}cerr<<"free witness";for(I a:f.w)cerr<<" "<<a;cerr<<"\n";}return best>=3;
 };
 // The full closure starts with all individually feasible patterns. Anchored closure
 // starts only with patterns using >=3t-7 colors, as justified by the dense check.
 vector<int> todo;set<int> queued;
 if(anchored){for(auto&R:anchors){int i=seen.at(R);todo.push_back(i);queued.insert(i);}cerr<<"ANCHORS "<<todo.size()<<"\n";}
 else for(int i=0;i<B;i++){todo.push_back(i);queued.insert(i);}
 for(size_t qi=0;qi<todo.size();qi++){
  size_t a=todo[qi];Flat f=flats[a];if(checkflat(f)){cout<<"FOUND 3 t="<<t<<" s="<<s<<" flats="<<flats.size()<<"\n";return 0;}
  int d=n-f.R.size();if(d<=1)continue;
  if(hyper){
  Mat Q=palette(f.R);unordered_set<Vec,Hash> hyperplanes;auto fs=freecols(f.R,n);
  for(int i=0;i<s;i++)for(int j=i+2;j<s;j++)for(int k=i+1;k<j;k++)for(int l=k;l<j;l++){
   Vec u=plusv(plusv(Q[i],Q[j]),plusv(Q[k],Q[l]),-1);bool pos=false,neg=false;for(I v:u){pos|=v>0;neg|=v<0;}if(!pos||!neg)continue;u=norm(move(u));if(!hyperplanes.insert(u).second)continue;
   Vec v(n);for(int b=0;b<d;b++)v[fs[b]]=u[b];Mat J=f.R;if(!add(J,move(v)))continue;
   if(!seen.count(J)){auto w=positive(J,n);if(w.empty())continue;put(J,move(w));}int index=seen.at(J);if(queued.insert(index).second)todo.push_back(index);
  }
  }else{
  Mat K=kernel(f.R);unordered_set<Mat,MHash>restrictedSeen;
  for(int b=0;b<B;b++){if((size_t)b==a)continue;Mat H;bool impossible=false;for(auto&row:flats[b].R){Vec u(d);for(int i=0;i<n;i++)if(row[i])for(int j=0;j<d;j++)u[j]=checked((W)u[j]+(W)row[i]*K[i][j]);bool pos=false,neg=false;for(I v:u){pos|=v>0;neg|=v<0;}if(pos!=neg){impossible=true;break;}if(!pos)continue;if(add(H,move(u))){for(auto &h:H)if(all_of(h.begin(),h.end(),[](I x){return x>=0;})){impossible=true;break;}}if(impossible||(int)H.size()==d){impossible=true;break;}}if(impossible||H.empty()||!restrictedSeen.insert(H).second)continue;
   // positivity on the original coordinates requires all K z>0; lift the small-dimensional relations to original free columns and check exact.
   auto fs=freecols(f.R,n);Mat J=f.R;for(auto&row:H){Vec v(n);for(int j=0;j<d;j++)v[fs[j]]=row[j];add(J,move(v));}if(!seen.count(J)){auto w=positive(J,n);if(w.empty())continue;put(J,move(w));}int index=seen.at(J);if(queued.insert(index).second)todo.push_back(index);
  }
  }
  if(qi%100==0)cerr<<"processed "<<qi<<" / "<<todo.size()<<" all="<<flats.size()<<"\n";
 }
 cout<<"RESULT t="<<t<<" s="<<s<<" max="<<best<<" visited_flats="<<todo.size()<<" all_flats="<<flats.size()<<" maxcliques="<<maxcliques<<" hist";for(auto [k,v]:hist)cout<<" "<<k<<":"<<v;cout<<"\n";
}
