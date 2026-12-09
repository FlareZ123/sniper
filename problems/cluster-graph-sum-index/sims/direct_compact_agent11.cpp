#define main original_main
#include "cluster_merge_agent4.cpp"
#undef main
// Exact unordered additive models. No sum ordering chambers.
struct Shape {M A;vector<vector<int>> color;V sizes;vector<V> sig;V key;int u,d,k;};
using Buckets=unordered_map<V,vector<Shape>,VH>;
struct Layer {unordered_map<V,int,VH> scalars;Buckets models;};
long long flats=0,rejected=0,attempt=0,duplicates=0,accepted=0,isoCalls=0;
M proj(const M&A,const M&K){M B;for(auto&v:A)B.push_back(project(v,K));return B;}
void normshape(M &A){auto a=A[0];I g=0;for(auto&v:A){v=plusv(v,a,-1);for(I x:v)g=gcd(g,abs(x));}if(!g)throw runtime_error("zero shape");if(g>1)for(auto&v:A)for(I &x:v)x/=g;}
Shape build(M A){normshape(A);int k=A.size(),d=A[0].size();Shape S;S.A=move(A);S.d=d;S.k=k;S.color.assign(k,vector<int>(k,-1));map<V,int> C;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++){V z=plusv(S.A[i],S.A[j]);int c=C.size();auto [it,newv]=C.emplace(move(z),c);if(newv)S.sizes.push_back(0);c=it->second;S.sizes[c]++;S.color[i][j]=S.color[j][i]=c;}S.u=C.size();S.sig.resize(k);for(int i=0;i<k;i++){V q;for(int j=0;j<k;j++)if(i!=j)q.push_back(S.sizes[S.color[i][j]]);sort(q.begin(),q.end());S.sig[i]=q;}auto U=S.sig;sort(U.begin(),U.end());S.key={d,S.u};for(auto&v:U)S.key.insert(S.key.end(),v.begin(),v.end());return S;}
bool iso(const Shape&A,const Shape&B,const vector<pair<int,int>>&fixed={}){isoCalls++;int k=A.k;vector<int> order,m(k,-1),cm(A.u,-1),ci(B.u,-1);vector<bool>used(k);vector<int> freq(k);for(int i=0;i<k;i++)for(int j=0;j<k;j++)freq[i]+=A.sig[i]==B.sig[j];for(auto [i,j]:fixed){if(m[i]>=0||used[j]||A.sig[i]!=B.sig[j])return false;for(int p:order){int a=A.color[i][p],b=B.color[j][m[p]];if(A.sizes[a]!=B.sizes[b]||(cm[a]>=0&&cm[a]!=b)||(ci[b]>=0&&ci[b]!=a))return false;cm[a]=b;ci[b]=a;}m[i]=j;used[j]=true;order.push_back(i);}vector<int> rest;for(int i=0;i<k;i++)if(m[i]<0)rest.push_back(i);sort(rest.begin(),rest.end(),[&](int a,int b){return freq[a]<freq[b];});order.insert(order.end(),rest.begin(),rest.end());function<bool(int)>dfs=[&](int l){if(l==k)return true;int i=order[l];for(int j=0;j<k;j++)if(!used[j]&&A.sig[i]==B.sig[j]){vector<int>added;bool ok=true;for(int q=0;q<l;q++){int p=order[q],a=A.color[i][p],b=B.color[j][m[p]];if(A.sizes[a]!=B.sizes[b]||(cm[a]>=0&&cm[a]!=b)||(ci[b]>=0&&ci[b]!=a)){ok=false;break;}if(cm[a]<0){cm[a]=b;ci[b]=a;added.push_back(a);}}if(ok){used[j]=true;m[i]=j;if(dfs(l+1))return true;used[j]=false;}for(int a:added){ci[cm[a]]=-1;cm[a]=-1;}}return false;};return dfs(fixed.size());}
// All shapes produced by the exact equality recursion have their full linear equality space.
// Rank-one shapes from the optional ray shortcut need coordinate key, not edge equivalence.
V coordKey1(const M&A){V a;for(auto&v:A)a.push_back(v[0]);sort(a.begin(),a.end());I g=0,off=a[0];for(I &x:a){x-=off;g=gcd(g,x);}for(I &x:a)x/=g;V b;for(auto i=a.rbegin();i!=a.rend();i++)b.push_back(a.back()-*i);return min(a,b);}
void insertScalar(Layer&dest,V k,int bound){attempt++;sort(k.begin(),k.end());I off=k[0],g=0;for(I&x:k){x=ck((W)x-off);g=gcd(g,x);}if(!g)throw runtime_error("zero scalar");for(I&x:k)x/=g;V b;for(auto i=k.rbegin();i!=k.rend();i++)b.push_back(k.back()-*i);if(b<k)k=move(b);if(dest.scalars.count(k)){duplicates++;return;}set<I>P;for(int i=0;i<(int)k.size();i++)for(int j=i+1;j<(int)k.size();j++)P.insert(ck((W)k[i]+k[j]));if((int)P.size()>bound)throw runtime_error("palette count mismatch");dest.scalars.emplace(move(k),P.size());accepted++;}
void insertShape(Layer&dest,M A,int bound){if(A[0].size()==1){V k;for(auto&v:A)k.push_back(v[0]);insertScalar(dest,move(k),bound);return;}attempt++;Shape S=build(move(A));if(S.u>bound)throw runtime_error("palette count mismatch");auto&v=dest.models[S.key];for(auto&old:v)if(iso(S,old)){duplicates++;return;}v.push_back(move(S));accepted++;}
void extendScalar(const V&A,int u,Layer&dest,int bound){int k=A.size();if(u+k<=bound){M B;for(I x:A)B.push_back({x,0});B.push_back({0,1});insertShape(dest,move(B),bound);}set<I>P;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)P.insert(ck((W)A[i]+A[j]));if((int)P.size()!=u)throw runtime_error("scalar palette mismatch");map<I,int> mm;for(I p:P)for(I a:A){I x=ck((W)p-a);if(x<A.front()||x>A.back())mm[x]++;}int need=max(1,u+k-bound);for(auto [x,c]:mm)if(c>=need&&c<=k-2){V B=A;B.push_back(x);insertScalar(dest,move(B),bound);}}
M palette2(const M&A){set<V>P;int k=A.size();for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)P.insert(plusv(A[i],A[j]));return M(P.begin(),P.end());}
// Projected old sums must remain distinct, and the added point must be new.
// A scalar shape only allows an insertion outside its hull, by choosing sorted prefix or its reflection.
// This also permits extra cases in higher rank; extra cases cannot invalidate an exclusion.
bool outside1(const M&A,const V&x){if(x.size()!=1)return true;I lo=LLONG_MAX,hi=LLONG_MIN;for(auto&v:A){lo=min(lo,v[0]);hi=max(hi,v[0]);}return x[0]<lo||x[0]>hi;}
void extend(const Shape&S,Layer&dest,int bound){int k=S.k,d=S.d,u=S.u;const M&A=S.A;M P=palette2(A);if(u+k<=bound){M B=pad(A,d+1);V x(d+1);x.back()=1;B.push_back(x);insertShape(dest,move(B),bound);}
 map<V,int> mm;map<V,array<int,3>> reps;set<V> verts(A.begin(),A.end());for(auto&p:P)for(auto&a:A){V x=plusv(p,a,-1);if(!verts.count(x))mm[x]++;}M L;V mult;for(auto&[x,c]:mm){L.push_back(x);mult.push_back(c);}int l=L.size(),need=max(1,u+k-bound);
 if(d<=2){for(int i=0;i<l;i++)if(mult[i]>=need&&mult[i]<=k-2&&outside1(A,L[i])){M B=A;B.push_back(L[i]);insertShape(dest,move(B),bound);}if(d==1)return;
  set<pair<I,I>> rays;for(int i=0;i<l;i++)for(int j=i+1;j<l;j++){I a=L[i][0]-L[j][0],b=L[i][1]-L[j][1],g=gcd(abs(a),abs(b));if(!g)throw runtime_error("duplicate forms");a/=g;b/=g;if(a<0||(a==0&&b<0)){a=-a;b=-b;}rays.insert({b,-a});}
  for(auto [a,b]:rays){flats++;auto val=[&](const V&x){return ck((W)a*x[0]+(W)b*x[1]);};set<I> pv,av;V v;for(auto&x:A){I z=val(x);v.push_back(z);av.insert(z);}if((int)av.size()!=k){rejected++;continue;}for(auto&x:P)pv.insert(val(x));if((int)pv.size()!=u){rejected++;continue;}map<I,pair<int,int>> groups;for(int j=0;j<l;j++){auto &p=groups[val(L[j])];p.first++;p.second+=mult[j];}for(auto [x,c]:groups)if(c.first>=2&&c.second>=need&&c.second<=k-2&&(x<*av.begin()||x>*av.rbegin())){M B;for(I z:v)B.push_back({z});B.push_back({x});insertShape(dest,move(B),bound);}}
  return;
 }
 // An automorphism preserving the entire pair-sum partition acts affinely on the
 // full equality kernel. One marked triple representation suffices to establish
 // equivalence of two candidate L forms; failures only cost time.
 for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)for(int a=0;a<k;a++)if(a!=i&&a!=j){V x=plusv(plusv(A[i],A[j]),A[a],-1);if(mm.count(x))reps.emplace(move(x),array<int,3>{i,j,a});}
 vector<int> representatives;for(int i=0;i<l;i++){auto r=reps.at(L[i]);bool eq=false;for(int j:representatives){auto q=reps.at(L[j]);if(S.sig[r[2]]!=S.sig[q[2]])continue;if(iso(S,S,{{r[0],q[0]},{r[1],q[1]},{r[2],q[2]}})||iso(S,S,{{r[0],q[1]},{r[1],q[0]},{r[2],q[2]}})){eq=true;break;}}if(!eq)representatives.push_back(i);}
 for(int i:representatives){
   M rel;for(int j=0;j<l;j++)if(i!=j)rel.push_back(plusv(L[j],L[i],-1));
   unordered_set<M,MH> done;M R;
   function<void()>dfs=[&](){if(!done.insert(R).second)return;flats++;int f=d-R.size();if(f<1)return;
    M K=kernel(R,d),B=proj(A,K),P2=proj(P,K);set<V> bp(P2.begin(),P2.end()),vv(B.begin(),B.end());if((int)bp.size()!=u||(int)vv.size()!=k){rejected++;return;}V x=project(L[i],K);if(vv.count(x)||!outside1(B,x)){rejected++;return;}
    int c=0;for(auto&a:B)c+=bp.count(plusv(a,x));if(c>k-2){rejected++;return;}
    for(int j=0;j<i;j++)if(project(L[j],K)==x)return;
    if(c>=need){M C=B;C.push_back(x);insertShape(dest,move(C),bound);}
    if(f==1)return;set<V> hyper;
    for(auto&row:rel){V z=reduce(row,R);if(z.empty()||!hyper.insert(z).second)continue;M old=R;if(!add(R,z))throw runtime_error("rank mismatch");dfs();R=move(old);}
   };dfs();
 }
}
void outputLayer(const Layer&cur,int t,const string&fn){ofstream out(fn);if(!out)throw runtime_error("output unavailable");map<pair<int,int>,int> hist;int bound=3*t-5;for(auto&[A,u]:cur.scalars){if(u>bound||u>=A.back()+t-2)continue;hist[{u,1}]++;out<<u<<" 1";for(I x:A)out<<" "<<x;out<<"\n";}for(auto&[key,vec]:cur.models)for(auto&S:vec){M A=S.A;int u=S.u,d=S.d;if(u>bound)continue;sort(A.begin(),A.end());hist[{u,d}]++;out<<u<<" "<<d;for(auto&v:A)for(I z:v)out<<" "<<z;out<<"\n";}if(!out)throw runtime_error("output write failure");cout<<"ORDER "<<t<<"\n";for(auto [k,c]:hist)cout<<k.first<<" "<<k.second<<" "<<c<<"\n";cout.flush();}
int main(int argc,char**argv){if(argc!=3)throw runtime_error("usage: target outputprefix");int t=atoi(argv[1]);string fn=argv[2];Layer cur;insertScalar(cur,{0,1},1);for(int k=2;k<t;k++){int bound=t+2*(k+1)-5;Layer next;long long ns=0,old=0;auto begin=chrono::steady_clock::now();auto progress=[&](){old++;if(old%10000==0)cerr<<"progress k="<<k<<" old="<<old<<" accepted="<<accepted<<" flats="<<flats<<"\n";};for(auto&[A,u]:cur.scalars){extendScalar(A,u,next,bound);progress();}for(auto&[key,vec]:cur.models)for(auto&S:vec){extend(S,next,bound);progress();}map<pair<int,int>,int> hist;for(auto&[A,u]:next.scalars){ns++;hist[{u,1}]++;}for(auto&[key,vec]:next.models)for(auto&S:vec){ns++;hist[{S.u,S.d}]++;}cerr<<"k="<<k+1<<" count="<<ns<<" flats="<<flats<<" rejected="<<rejected<<" attempt="<<attempt<<" duplicates="<<duplicates<<" isoCalls="<<isoCalls<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";for(auto [k,c]:hist)cerr<<"("<<k.first<<","<<k.second<<")="<<c<<" ";cerr<<"\n";cur=move(next);if(k+1>=11)outputLayer(cur,k+1,fn+to_string(k+1)+".txt");}}
