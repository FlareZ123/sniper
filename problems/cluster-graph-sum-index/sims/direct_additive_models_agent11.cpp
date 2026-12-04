#define main original_main
#include "cluster_merge_agent4.cpp"
#undef main
// Exact unordered additive models. No sum ordering chambers.
struct Shape {M A;vector<vector<int>> color;V sizes;vector<V> sig;V key;int u,d,k;};
using Buckets=unordered_map<V,vector<Shape>,VH>;
long long flats=0,rejected=0,attempt=0,duplicates=0,accepted=0,isoCalls=0;
M proj(const M&A,const M&K){M B;for(auto&v:A)B.push_back(project(v,K));return B;}
void normshape(M &A){auto a=A[0];I g=0;for(auto&v:A){v=plusv(v,a,-1);for(I x:v)g=gcd(g,abs(x));}if(!g)throw runtime_error("zero shape");if(g>1)for(auto&v:A)for(I &x:v)x/=g;}
Shape build(M A){normshape(A);int k=A.size(),d=A[0].size();Shape S;S.A=move(A);S.d=d;S.k=k;S.color.assign(k,vector<int>(k,-1));map<V,int> C;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++){V z=plusv(S.A[i],S.A[j]);int c=C.size();auto [it,newv]=C.emplace(move(z),c);if(newv)S.sizes.push_back(0);c=it->second;S.sizes[c]++;S.color[i][j]=S.color[j][i]=c;}S.u=C.size();S.sig.resize(k);for(int i=0;i<k;i++){V q;for(int j=0;j<k;j++)if(i!=j)q.push_back(S.sizes[S.color[i][j]]);sort(q.begin(),q.end());S.sig[i]=q;}auto U=S.sig;sort(U.begin(),U.end());S.key={d,S.u};for(auto&v:U)S.key.insert(S.key.end(),v.begin(),v.end());return S;}
bool iso(const Shape&A,const Shape&B){isoCalls++;int k=A.k;vector<int> order(k),m(k,-1),cm(A.u,-1),ci(B.u,-1);vector<bool>used(k);iota(order.begin(),order.end(),0);vector<int> freq(k);for(int i=0;i<k;i++)for(int j=0;j<k;j++)freq[i]+=A.sig[i]==B.sig[j];sort(order.begin(),order.end(),[&](int a,int b){return freq[a]<freq[b];});function<bool(int)>dfs=[&](int l){if(l==k)return true;int i=order[l];for(int j=0;j<k;j++)if(!used[j]&&A.sig[i]==B.sig[j]){vector<int>added;bool ok=true;for(int q=0;q<l;q++){int p=order[q],a=A.color[i][p],b=B.color[j][m[p]];if(A.sizes[a]!=B.sizes[b]||(cm[a]>=0&&cm[a]!=b)||(ci[b]>=0&&ci[b]!=a)){ok=false;break;}if(cm[a]<0){cm[a]=b;ci[b]=a;added.push_back(a);}}if(ok){used[j]=true;m[i]=j;if(dfs(l+1))return true;used[j]=false;}for(int a:added){ci[cm[a]]=-1;cm[a]=-1;}}return false;};return dfs(0);}
// All shapes produced by the exact equality recursion have their full linear equality space.
// Rank-one shapes from the optional ray shortcut need coordinate key, not edge equivalence.
V coordKey1(const M&A){V a;for(auto&v:A)a.push_back(v[0]);sort(a.begin(),a.end());I g=0,off=a[0];for(I &x:a){x-=off;g=gcd(g,x);}for(I &x:a)x/=g;V b;for(auto i=a.rbegin();i!=a.rend();i++)b.push_back(a.back()-*i);return min(a,b);}
void insertShape(Buckets&dest,M A,int bound){attempt++;Shape S=build(move(A));if(S.u>bound)throw runtime_error("palette count mismatch");if(S.d==1){V k=coordKey1(S.A);S.key.insert(S.key.end(),k.begin(),k.end());}auto&v=dest[S.key];for(auto&old:v)if(iso(S,old)){duplicates++;return;}v.push_back(move(S));accepted++;}
M palette2(const M&A){set<V>P;int k=A.size();for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)P.insert(plusv(A[i],A[j]));return M(P.begin(),P.end());}
// Projected old sums must remain distinct, and the added point must be new.
// A scalar shape only allows an insertion outside its hull, by choosing sorted prefix or its reflection.
// This also permits extra cases in higher rank; extra cases cannot invalidate an exclusion.
bool outside1(const M&A,const V&x){if(x.size()!=1)return true;I lo=LLONG_MAX,hi=LLONG_MIN;for(auto&v:A){lo=min(lo,v[0]);hi=max(hi,v[0]);}return x[0]<lo||x[0]>hi;}
void extend(const Shape&S,Buckets&dest,int bound){int k=S.k,d=S.d,u=S.u;const M&A=S.A;M P=palette2(A);if(u+k<=bound){M B=pad(A,d+1);V x(d+1);x.back()=1;B.push_back(x);insertShape(dest,move(B),bound);}
 map<V,int> mm;set<V> verts(A.begin(),A.end());for(auto&p:P)for(auto&a:A){V x=plusv(p,a,-1);if(!verts.count(x))mm[x]++;}M L;V mult;for(auto&[x,c]:mm){L.push_back(x);mult.push_back(c);}int l=L.size(),need=max(1,u+k-bound);
 if(d==1){for(int i=0;i<l;i++)if(mult[i]>=need&&mult[i]<=k-2&&outside1(A,L[i])){M B=A;B.push_back(L[i]);insertShape(dest,move(B),bound);}return;}
 for(int i=0;i<l;i++){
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
int main(int argc,char**argv){int t=atoi(argv[1]);string fn=argv[2];Buckets cur;insertShape(cur,{{0},{1}},1);for(int k=2;k<t;k++){int bound=t+2*(k+1)-5;Buckets next;long long ns=0,old=0;auto begin=chrono::steady_clock::now();for(auto&[key,vec]:cur)for(auto&S:vec){extend(S,next,bound);old++;if(old%1000==0)cerr<<"progress k="<<k<<" old="<<old<<" accepted="<<accepted<<" flats="<<flats<<"\n";}map<pair<int,int>,int> hist;for(auto&[key,vec]:next)for(auto&S:vec){ns++;hist[{S.u,S.d}]++;}cerr<<"k="<<k+1<<" count="<<ns<<" flats="<<flats<<" rejected="<<rejected<<" attempt="<<attempt<<" duplicates="<<duplicates<<" isoCalls="<<isoCalls<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";for(auto [k,c]:hist)cerr<<"("<<k.first<<","<<k.second<<")="<<c<<" ";cerr<<"\n";cur=move(next);}
 ofstream out(fn);map<pair<int,int>,int> hist;for(auto&[key,vec]:cur)for(auto&S:vec){M A=S.A;int u=S.u,d=S.d;if(d==1){V a=coordKey1(A);if(u>=a.back()+t-2)continue;A.clear();for(I x:a)A.push_back({x});}else{sort(A.begin(),A.end());}hist[{u,d}]++;out<<u<<" "<<d;for(auto&v:A)for(I z:v)out<<" "<<z;out<<"\n";}for(auto [k,c]:hist)cout<<k.first<<" "<<k.second<<" "<<c<<"\n";
}
