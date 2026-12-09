// Agent11: based on Agent10 exact checker blob ed4540524662fe52a4b91132a535422ca79155ad.
// New 2D complete ray refinement and fast primitive integer palette packing.
#include <bits/stdc++.h>
using namespace std; using I=long long; using W=__int128_t; using V=vector<I>;using M=vector<V>;
I ck(W x){if(x<LLONG_MIN+1||x>LLONG_MAX)throw runtime_error("int64 overflow");return (I)x;}
int piv(const V&a){for(int j=0;j<(int)a.size();j++)if(a[j])return j;return -1;}
V norm(V a,bool sign=true){I g=0;for(I x:a)g=gcd(g,abs(x));if(!g)return {};if(sign&&a[piv(a)]<0)g=-g;for(auto&x:a)x/=g;return a;}
V elim(const V&a,const V&b,int j,bool orient=true){int n=a.size();vector<W> v(n);W g=0;for(int k=0;k<n;k++){v[k]=(W)b[j]*a[k]-(W)a[j]*b[k];W u=v[k];if(u<0)u=-u;while(u){W z=g%u;g=u;u=z;}}if(!g)return {};int s=1;if(orient){for(W x:v)if(x){s=x>0?1:-1;break;}}else if(b[j]<0)s=-1;V r(n);for(int k=0;k<n;k++)r[k]=ck(s*(v[k]/g));return r;}
V reduce(V a,const M&R,bool orient=true){for(auto&b:R){int j=piv(b);if(a[j]){a=elim(a,b,j,orient);if(a.empty())return a;}}return norm(move(a),orient);}
bool add(M&R,V a){a=reduce(move(a),R);if(a.empty())return false;int j=piv(a);for(auto&b:R)if(b[j])b=elim(b,a,j);R.insert(lower_bound(R.begin(),R.end(),j,[](const V&v,int x){return piv(v)<x;}),move(a));return true;}
V freecols(const M&R,int n){V f;int i=0;for(int j=0;j<n;j++)if(i<(int)R.size()&&piv(R[i])==j)i++;else f.push_back(j);return f;}
W dot(const V&a,const V&b){W r=0;for(int j=0;j<(int)a.size();j++){W u;if(__builtin_add_overflow(r,(W)a[j]*b[j],&u))throw runtime_error("dot overflow");r=u;}return r;}
V plusv(const V&a,const V&b,int c=1){V r(a.size());for(int j=0;j<(int)a.size();j++)r[j]=ck((W)a[j]+(W)c*b[j]);return r;}
V scale(V a,int c){for(auto&x:a)x=ck((W)x*c);return a;}
I lcmck(I a,I b){return ck((W)(a/gcd(a,b))*b);}
// All returned kernel rows have a common positive multiplier.
M kernel(const M&R,int n){V f=freecols(R,n);int d=f.size();M K(n,V(d));I L=1;for(auto&r:R)L=lcmck(L,r[piv(r)]);for(int j=0;j<d;j++)K[f[j]][j]=L;for(auto&r:R){int i=piv(r);for(int j=0;j<d;j++)K[i][j]=ck(-(W)r[f[j]]*(L/r[i]));}return K;}
V project(const V&a,const M&K){int d=K[0].size();V v(d);for(int i=0;i<(int)a.size();i++)if(a[i])for(int j=0;j<d;j++)v[j]=ck((W)v[j]+(W)a[i]*K[i][j]);return v;}
V ray(const M&R,int d){if((int)R.size()!=d-1)return {};auto K=kernel(R,d);V z(d);for(int i=0;i<d;i++)z[i]=K[i][0];return z;}
struct VH{size_t operator()(const V&a)const{size_t h=0x9e3779b9;for(I x:a)h^=hash<I>{}(x)+0x9e3779b9+(h<<6)+(h>>2);return h;}};
struct MH{size_t operator()(const M&a)const{size_t h=0x7f4a7c15;for(auto&v:a)h^=VH{}(v)+0x9e3779b9+(h<<6)+(h>>2);return h;}};
// Exact strict cone feasibility. Includes every coordinate positivity row.
// A z>=0 is pointed; all rows strictly feasible iff extreme rays cover every row.
V positive(M A,int d){if(!d)return {};for(int j=0;j<d;j++){V z(d);z[j]=1;A.push_back(z);}unordered_set<V,VH> seen;M B;V ones(d,1);bool one=true;for(auto&a:A){a=norm(move(a),false);if(a.empty()||none_of(a.begin(),a.end(),[](I x){return x>0;}))return {};if(dot(a,ones)<=0)one=false;if(all_of(a.begin(),a.end(),[](I x){return x>=0;}))continue;if(seen.insert(a).second)B.push_back(move(a));}if(one)return ones;for(int j=0;j<d;j++){V z(d);z[j]=1;B.push_back(z);}int m=B.size();vector<int> cover(m);int nc=0;V out(d);M R;function<void(int)>rec=[&](int k){if(nc==m)return;if((int)R.size()==d-1){V z=ray(R,d);if(z.empty())return;int sign=0;vector<W> val(m);for(int i=0;i<m;i++){val[i]=dot(B[i],z);if(val[i]){int s=val[i]>0?1:-1;if(sign&&s!=sign)return;sign=s;}}if(!sign)return;bool fresh=false;for(int i=0;i<m;i++)if(val[i]&&!cover[i]){cover[i]=1;nc++;fresh=true;}if(fresh)for(int j=0;j<d;j++)out[j]=ck((W)out[j]+(W)sign*z[j]);return;}int need=d-1-R.size();for(int i=k;i<=m-need&&nc<m;i++){M old=R;if(add(R,B[i]))rec(i+1);R=move(old);}};rec(0);if(nc!=m)return {};for(auto&a:B)if(dot(a,out)<=0)throw runtime_error("positive error");return out;}
M constraints(const M&P,int n){M A;for(int i=0;i<n;i++){V z(n);z[i]=1;A.push_back(z);}for(int i=1;i<(int)P.size();i++)A.push_back(plusv(P[i],P[i-1],-1));return A;}
V feasible(const M&R,const M&A,int n){if((int)R.size()>=n)return {};M K=kernel(R,n),B;for(auto&v:A)B.push_back(project(v,K));return positive(move(B),n-R.size());}
// Cheap feasibility screen: every strict inequality must have a positive free coordinate.
bool cheap(const M&R,const M&A,int n){if((int)R.size()>=n)return false;M K=kernel(R,n);for(auto&v:K)if(none_of(v.begin(),v.end(),[](I x){return x>0;}))return false;for(auto&v:A){V b=project(v,K);if(none_of(b.begin(),b.end(),[](I x){return x>0;}))return false;}return true;}
// Enumerate exact ordered sumset patterns by merging the new star of sums.
struct Pattern{M R,P;};
long long calls=0,branches=0;vector<map<pair<int,int>,long long>> stats;
int T,S,Ntarget=4;vector<Pattern> finals;bool densebad=false;
M pad(const M&A,int n){M B=A;for(auto&v:B)v.resize(n);return B;}
V vertex(int k,int n){V x(n);for(int i=0;i<k;i++)x[i]=1;return x;}
void enumerate(int k,const M&R0,const M&P0){
 int n=k-1;stats[k][{(int)P0.size(),n-(int)R0.size()}]++;
 if(k==T){finals.push_back({R0,P0});return;}
 int bound=S-2*(T-(k+1));if((int)P0.size()+2>bound)return;
 n=k;M R=pad(R0,n),P=pad(P0,n),N;V x=vertex(k,n);for(int j=0;j<k;j++)N.push_back(plusv(x,vertex(j,n)));
 M A=constraints(P,n),Q;int p=P.size(),q=N.size();
 function<void(int,int)> merge=[&](int i,int j){calls++;if((int)Q.size()+max(p-i,q-j)>bound)return;if(i==p||j==q){int old=Q.size();while(i<p)Q.push_back(P[i++]);while(j<q)Q.push_back(N[j++]);if((int)Q.size()<=bound){M C=constraints(Q,n);auto w=feasible(R,C,n);if(!w.empty())enumerate(k+1,R,Q);}Q.resize(old);return;}
  V f=plusv(N[j],P[i],-1);V red=reduce(f,R,false);bool pos=false,neg=false;for(I z:red){pos|=z>0;neg|=z<0;}if(!pos&&!neg){Q.push_back(P[i]);merge(i+1,j+1);Q.pop_back();return;}
  if(pos&&neg){M old=R;add(R,f);if(cheap(R,A,n)){Q.push_back(P[i]);merge(i+1,j+1);Q.pop_back();}R=move(old);}
  if(pos){A.push_back(f);Q.push_back(P[i]);merge(i+1,j);Q.pop_back();A.pop_back();}
  if(neg){A.push_back(scale(f,-1));Q.push_back(N[j]);merge(i,j+1);Q.pop_back();A.pop_back();}
 };merge(0,0);
}
struct Pack{int best=0;long long flats=0,maxcliques=0;map<int,long long>hist;};
Pack report;
bool packing(const M&Q,const V&w,int t){int s=Q.size(),d=w.size();unordered_set<V,VH> pal,xs;for(auto&a:Q)pal.insert(scale(a,2));int low=s-2*t+6;for(int i=0;i<low;i++)for(int j=i+1;j<low;j++)for(int k=j+1;k<low;k++)xs.insert(plusv(plusv(Q[i],Q[j]),Q[k],-1));
 auto less=[&](const V&a,const V&b){W x=dot(a,w),y=dot(b,w);if(x!=y)return x<y;return a<b;};unordered_map<V,int,VH> id;vector<V> labels;vector<vector<int>> C;auto getid=[&](const V&v){auto it=id.find(v);if(it!=id.end())return it->second;int u=labels.size();id.emplace(v,u);labels.push_back(v);return u;};
 for(auto&x:xs){vector<V> ys;for(int l=0;l<=s-t+1;l++){V y=plusv(scale(Q[l],2),x,-1);if(less(x,y))ys.push_back(move(y));}int h=ys.size();if(h<t-1)continue;vector<uint32_t>adj(h);for(int i=0;i<h;i++)for(int j=i+1;j<h;j++)if(pal.count(plusv(ys[i],ys[j]))){adj[i]|=1u<<j;adj[j]|=1u<<i;}vector<int> sel;function<void(uint32_t,int)>dfs=[&](uint32_t m,int need){if(!need){vector<int> c{getid(x)};for(int i:sel)c.push_back(getid(ys[i]));sort(c.begin(),c.end());C.push_back(move(c));return;}while(__builtin_popcount(m)>=need){int i=__builtin_ctz(m);m&=m-1;sel.push_back(i);dfs(m&adj[i],need-1);sel.pop_back();}};dfs((1u<<h)-1,t-1);}
 sort(C.begin(),C.end());C.erase(unique(C.begin(),C.end()),C.end());report.maxcliques=max(report.maxcliques,(long long)C.size());int K=C.size();vector<vector<int>> good(K);auto disjoint=[&](const vector<int>&a,const vector<int>&b){int i=0,j=0;while(i<t&&j<t){if(a[i]==b[j])return false;if(a[i]<b[j])i++;else j++;}return true;};
 vector<int> sol,cur;for(int i=0;i<K;i++)for(int j=i+1;j<K;j++)if(disjoint(C[i],C[j]))good[i].push_back(j);vector<int> all(K);iota(all.begin(),all.end(),0);
 function<bool(const vector<int>&)> pack=[&](const vector<int>& cand){if(cur.size()>sol.size())sol=cur;if((int)cur.size()==Ntarget)return true;if(cur.size()+cand.size()<=sol.size())return false;for(size_t p=0;p<cand.size();p++){if(cur.size()+cand.size()-p<=sol.size())break;int i=cand[p];vector<int> next;set_intersection(cand.begin()+p+1,cand.end(),good[i].begin(),good[i].end(),back_inserter(next));cur.push_back(i);if(pack(next))return true;cur.pop_back();}return false;};pack(all);
 report.flats++;report.hist[sol.size()]++;if((int)sol.size()>report.best){report.best=sol.size();cerr<<"NEW best="<<report.best<<" d="<<d<<" cliques="<<K<<" flat="<<report.flats<<"\n";for(int i:sol){cerr<<"clique ";for(int j:C[i]){cerr<<"[";for(I a:labels[j])cerr<<a<<",";cerr<<"]";}cerr<<"\n";}cerr<<"free witness ";for(I a:w)cerr<<a<<" ";cerr<<"\n";}
 if((int)sol.size()==Ntarget){vector<V> L;for(int i:sol)for(int j:C[i])L.push_back(labels[j]);V z=w;I B=2;bool ok=false;for(int tries=0;tries<30;tries++,B*=2){I den=1;for(int j=0;j<d;j++)den=ck((W)den*B);for(int j=0;j<d;j++){I q=1;for(int k=j+1;k<d;k++)q=ck((W)q*B);z[j]=ck((W)w[j]*den+q);}set<I> vals;ok=true;for(auto&v:L)if(!vals.insert(ck(dot(v,z))).second)ok=false;for(int i=1;i<s;i++)if(dot(plusv(Q[i],Q[i-1],-1),z)<=0)ok=false;if(ok)break;}if(!ok)throw runtime_error("no generic witness");cout<<"WITNESS doubled labels\n";for(int i=0;i<Ntarget;i++){for(int j=0;j<t;j++)cout<<ck(dot(L[i*t+j],z))<<" ";cout<<"\n";}return true;}return false;
}

// Scalar specialization of packing(): all labels are doubled, and the
// primitive palette is normalized up to translation, scale and reflection.
unordered_set<V,VH> visited1;
long long fast2Rays=0,scalarVisits=0;
bool scalarPacking(V q,int t){
 I g=0,a0=q.front();for(auto&x:q){x=ck((W)x-a0);g=gcd(g,x);}
 if(!g)throw runtime_error("degenerate palette");for(auto&x:q)x/=g;
 V rev(q.size());for(int i=0;i<(int)q.size();i++)rev[i]=q.back()-q[q.size()-1-i];
 if(rev<q)q=move(rev);
 if(!visited1.insert(q).second)return false;
 scalarVisits++;
 int s=q.size(),low=s-2*t+6;
 unordered_set<I> pal,xs;pal.reserve(2*s);
 for(I a:q)pal.insert(ck((W)2*a));
 for(int i=0;i<low;i++)for(int j=i+1;j<low;j++)for(int k=j+1;k<low;k++)xs.insert(ck((W)q[i]+q[j]-q[k]));
 vector<V> C;
 for(I x:xs){
   V y;for(int l=0;l<=s-t+1;l++){I z=ck((W)2*q[l]-x);if(z>x)y.push_back(z);}
   int h=y.size();if(h<t-1)continue;if(h>=32)throw runtime_error("mask width");
   vector<uint32_t>adj(h);
   for(int i=0;i<h;i++)for(int j=i+1;j<h;j++)if(pal.count(ck((W)y[i]+y[j]))){adj[i]|=1u<<j;adj[j]|=1u<<i;}
   V sel{x};
   function<void(uint32_t,int)>dfs=[&](uint32_t m,int need){
     if(!need){C.push_back(sel);return;}
     while(__builtin_popcount(m)>=need){int i=__builtin_ctz(m);m&=m-1;sel.push_back(y[i]);dfs(m&adj[i],need-1);sel.pop_back();}
   };dfs((1u<<h)-1,t-1);
 }
 sort(C.begin(),C.end());C.erase(unique(C.begin(),C.end()),C.end());
 int K=C.size();report.maxcliques=max(report.maxcliques,(long long)K);
 vector<vector<int>>good(K);
 auto disjoint=[&](const V&a,const V&b){int i=0,j=0;while(i<t&&j<t){if(a[i]==b[j])return false;if(a[i]<b[j])i++;else j++;}return true;};
 for(int i=0;i<K;i++)for(int j=i+1;j<K;j++)if(disjoint(C[i],C[j]))good[i].push_back(j);
 vector<int> sol,cur,all(K);iota(all.begin(),all.end(),0);
 function<bool(const vector<int>&)> pack=[&](const vector<int>& cand){
   if(cur.size()>sol.size())sol=cur;if((int)cur.size()==Ntarget)return true;
   if(cur.size()+cand.size()<=sol.size())return false;
   for(size_t p=0;p<cand.size();p++){if(cur.size()+cand.size()-p<=sol.size())break;int i=cand[p];vector<int> next;
      set_intersection(cand.begin()+p+1,cand.end(),good[i].begin(),good[i].end(),back_inserter(next));cur.push_back(i);if(pack(next))return true;cur.pop_back();}
   return false;
 };pack(all);
 report.flats++;report.hist[sol.size()]++;
 if((int)sol.size()>report.best){report.best=sol.size();cerr<<"NEW scalar best="<<report.best<<" cliques="<<K<<" flat="<<report.flats<<"\n";}
 if((int)sol.size()==Ntarget){cout<<"WITNESS doubled labels\n";for(int i:sol){for(I x:C[i])cout<<x<<" ";cout<<"\n";}return true;}
 return false;
}

M paletteFlat(const M&Q){int s=Q.size(),d=Q[0].size();M col(d,V(s-1));for(int j=0;j<s-1;j++){V v=plusv(Q[j+1],Q[j],-1);for(int k=0;k<d;k++)col[k][j]=v[k];}M B;for(auto&v:col)add(B,v);M K=kernel(B,s-1);M R;int f=K[0].size();for(int j=0;j<f;j++){V z(s-1);for(int i=0;i<s-1;i++)z[i]=K[i][j];add(R,z);}return R;}
unordered_set<M,MH> visited;
long long patternCalls=0,patternLeaves=0,cacheHits=0;
bool directRefine(const M&Q,const M&A){
 int d=Q[0].size(),s=Q.size();
 if(d==1){V q;for(auto&v:Q)q.push_back(v[0]);for(int i=1;i<s;i++)if(q[i]<=q[i-1])throw runtime_error("non-increasing scalar palette");return scalarPacking(move(q),T);}
 M flat=paletteFlat(Q);if(!visited.insert(flat).second)return false;V w=positive(A,d);if(w.empty())throw runtime_error("infeasible visited");if(packing(Q,w,T))return true;if(d<=1)return false;
 // If all four-distinct-vertex parallelogram identities of a specialized
 // clique hold identically as forms, that clique already lifts generically.
 // Otherwise some nonzero difference of two palette pair-sums vanishes.
 // In dimension two its positive kernel is a unique primitive ray.
 if(d==2){
   using P2=pair<I,I>;vector<P2> sums;for(int i=0;i<s;i++)for(int j=i;j<s;j++)sums.push_back({ck((W)Q[i][0]+Q[j][0]),ck((W)Q[i][1]+Q[j][1])});
   sort(sums.begin(),sums.end());sums.erase(unique(sums.begin(),sums.end()),sums.end());
   set<P2> rays;
   for(int i=0;i<(int)sums.size();i++)for(int j=i+1;j<(int)sums.size();j++){
     I a=ck((W)sums[j].first-sums[i].first),b=ck((W)sums[j].second-sums[i].second);
     if(a<=0||b>=0)continue;I g=gcd(a,-b);rays.insert({-b/g,a/g});
   }
   for(auto [x,y]:rays){V z{x,y};bool ok=true;for(auto&v:A)if(dot(v,z)<=0){ok=false;break;}if(!ok)continue;
     V q;for(auto&v:Q)q.push_back(ck(dot(plusv(v,Q[0],-1),z)));
     for(int i=1;i<s;i++)if(q[i]<=q[i-1])throw runtime_error("ray palette order");
     fast2Rays++;if(scalarPacking(move(q),T))return true;
   }
   return false;
 }
 unordered_map<M,bool,MH> feasibleCache;unordered_set<M,MH> emitted;
 auto feasibleH=[&](const M&H){auto it=feasibleCache.find(H);if(it!=feasibleCache.end()){cacheHits++;return it->second;}bool ok=!feasible(H,A,d).empty();feasibleCache.emplace(H,ok);return ok;};
 auto emit=[&](const M&H){if(H.empty()||!emitted.insert(H).second)return false;patternLeaves++;M K=kernel(H,d),B,P;for(auto&a:A)B.push_back(project(a,K));for(auto&z:K)B.push_back(z);for(auto&a:Q)P.push_back(project(a,K));return directRefine(P,B);};
 int low=s-2*T+6;
 for(int a=0;a<low;a++)for(int b=a+1;b<low;b++)for(int c=b+1;c<low;c++){
  V x=plusv(plusv(Q[a],Q[b]),Q[c],-1);vector<int> star(T),last(T);star[1]=a;star[2]=b;last[0]=b;last[1]=c;last[2]=c;
  M H;
  function<bool(int)> vertexRec;
  vertexRec=[&](int v){patternCalls++;if(v==T)return emit(H);int hi=s-2*T+2+v;
   for(int r=last[0]+1;r<=hi;r++){
    auto oldlast=last;star[v]=r;last[0]=r;
    function<bool(int)> edgeRec=[&](int i){patternCalls++;if(i==v){last[v]=last[v-1];return vertexRec(v+1);}int lo=max(oldlast[i],last[i-1])+1;int h=s-2*T+2+i+v;if(lo>h)return false;V f=plusv(plusv(Q[star[i]],Q[r]),x,-1);
     for(int q=lo;q<=h;q++){
      V rel=reduce(plusv(f,Q[q],-1),H,false);if(rel.empty()){last[i]=q;bool found=edgeRec(i+1);last[i]=oldlast[i];return found;}
      bool pos=false,neg=false;for(I z:rel){pos|=z>0;neg|=z<0;}if(!pos)break;
      if(!neg)continue;M old=H;add(H,rel);if(feasibleH(H)){last[i]=q;if(edgeRec(i+1))return true;last[i]=oldlast[i];}H=move(old);
     }return false;
    };
    if(edgeRec(1))return true;last=move(oldlast);
   }return false;
  };
  if(vertexRec(3))return true;
 }
 return false;
}
bool anchor(const Pattern&pat){int n=T-1,u=pat.P.size(),extra=S-u,d=n-pat.R.size(),D=d+extra;M K=kernel(pat.R,n),P,A;for(auto&v:pat.P)P.push_back(project(v,K));for(auto&v:constraints(pat.P,n))A.push_back(project(v,K));for(auto&v:P)v.resize(D);for(auto&v:A)v.resize(D);
 vector<int> gaps(u+1);function<bool(int,int)>rec=[&](int i,int e){if(i==u){gaps[i]=e;M Q;int z=d;V v=P[0];for(int j=0;j<gaps[0];j++){v[z++]=-1;}for(int j=0;j<gaps[0];j++){Q.push_back(v);v[d+j]=0;}for(int j=0;j<u;j++){Q.push_back(P[j]);v=P[j];for(int l=0;l<gaps[j+1];l++){v[z++]=1;Q.push_back(v);}}if(z!=D||(int)Q.size()!=S)throw runtime_error("padding");M B=A;for(int j=1;j<S;j++)B.push_back(plusv(Q[j],Q[j-1],-1));if(positive(B,D).empty())return false;return directRefine(Q,B);}for(int j=0;j<=e;j++){gaps[i]=j;if(rec(i+1,e-j))return true;}return false;};return rec(0,extra);
}
int main(int argc,char**argv){if(argc<4)throw runtime_error("usage: t s target [start end] [smart|nondense|all]");T=atoi(argv[1]);S=atoi(argv[2]);Ntarget=atoi(argv[3]);if(T<3||S<2*T-3||S>30||Ntarget<1)throw runtime_error("range");stats.resize(T+1);enumerate(2,{},{{1}});cerr<<"MERGE CALLS "<<calls<<" finals "<<finals.size()<<"\n";for(int k=2;k<=T;k++){cerr<<"k="<<k;for(auto [p,c]:stats[k])cerr<<" ("<<p.first<<","<<p.second<<"):"<<c;cerr<<"\n";}string mode=argc>6?argv[6]:"all";if(mode=="smart"||mode=="nondense"){if(mode=="smart"&&(S!=3*T-4||Ntarget<4||T<6))throw runtime_error("smart range");if(mode=="nondense"&&(Ntarget<3||(S>3*T-5&&!(T>=8&&Ntarget>=4&&S==3*T-4))))throw runtime_error("nondense range");vector<Pattern> keep;for(auto&p:finals){int u=p.P.size(),d=T-1-p.R.size();bool dense=false;if(d==1){V z=ray(p.R,T-1);if(z[0]<0)for(auto&x:z)x=-x;I g=0,sum=0;for(I x:z){if(x<=0)throw runtime_error("bad gap");g=gcd(g,x);sum=ck((W)sum+x);}dense=u>=sum/g+T-2;}if(!dense||(mode=="smart"&&u>=S-1))keep.push_back(move(p));}finals=move(keep);cerr<<"FILTERED ANCHORS "<<finals.size()<<"\n";}
 // Deterministic sorting by anchor palette size descending, then dimension ascending;
 // prioritize large anchors and low-dimensional (fast) cases.
 stable_sort(finals.begin(),finals.end(),[](const Pattern&a,const Pattern&b){return make_pair(a.P.size(),a.R.size())>make_pair(b.P.size(),b.R.size());});
 int first=argc>4?atoi(argv[4]):0,last=argc>5?min(atoi(argv[5]),(int)finals.size()):(int)finals.size();if(first<0||last<first)throw runtime_error("invalid shard");int stride=argc>7?atoi(argv[7]):1,worker=argc>8?atoi(argv[8]):0;if(stride<1||worker<0||worker>=stride)throw runtime_error("worker");for(int i=first+worker;i<last;i+=stride){if((i-first-worker)/stride%25==0)cerr<<"anchor "<<i<<"/"<<finals.size()<<" visited "<<visited.size()<<" flats "<<report.flats<<" calls "<<patternCalls<<"\n";if(visited.size()>60000)visited.clear();if(visited1.size()>500000)visited1.clear();if(anchor(finals[i])){cout<<"FOUND t="<<T<<" s="<<S<<"\n";return 0;}}cout<<"RESULT t="<<T<<" s="<<S<<" best="<<report.best<<" flats="<<report.flats<<" shard="<<first<<":"<<last<<" anchors="<<finals.size()<<" stride="<<stride<<" worker="<<worker<<" maxcliques="<<report.maxcliques<<" pattern_calls="<<patternCalls<<" pattern_leaves="<<patternLeaves<<" cache_hits="<<cacheHits<<" fast2_rays="<<fast2Rays<<" scalar_visits="<<scalarVisits<<" hist";for(auto[k,c]:report.hist)cout<<" "<<k<<":"<<c;cout<<"\n";
}
