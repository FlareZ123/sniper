#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <queue>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using I=int64_t; using U=uint64_t;
#ifndef GEO_BITS
#define GEO_BITS 56
#endif
constexpr int BITS=GEO_BITS; constexpr I DEN=I(1)<<BITS;
constexpr int MAXN=16;
int n,dim,band=-1; bool dominant=false; string signs; vector<pair<int,int>> splits;
using H=array<int,MAXN>;
struct Ray{ H h; I w; };
U key(const H &h){U k=0; for(int j=0;j<n;++j){assert(-128<=h[j]&&h[j]<128); k|=U(h[j]+128)<<(8*j);}return k;}
H decode(U k){H h{};for(int j=0;j<n;++j)h[j]=int((k>>(8*j))&255)-128;return h;}
H neg(H h){for(int j=0;j<n;++j)h[j]=-h[j];return h;}
bool firstpos(const H&h){for(int j=0;j<n;++j)if(h[j])return h[j]>0;assert(false);return false;}
H transform(const H&h){H z=h;if(band>=0){if(dominant){for(int j=1;j<n;++j)z[j]+=band*z[0];}else{z={};for(int j=1;j<n;++j){z[2*(j-1)]=h[j]+band*h[0];z[2*(j-1)+1]=h[j]+(band+1)*h[0];}}}else for(auto [si,sj]:splits)z[sj]+=z[si];return z;}
struct Data{I base=0,opp=0; vector<Ray>L,R;};
Data build(int pc,int nc){
    unordered_map<U,I> m; Data d; H h{};
    auto rec=[&](auto&&self,int j,int sum,int exp)->void{
        if(exp+n-j>BITS)return;
        if(j==n){
            if(exp>BITS)return;
            assert(exp>=0);I w=I(1)<<(BITS-exp);
            H z=transform(h); int mn=0,mx=0,g=0;for(int t=0;t<dim;++t){mn=min(mn,z[t]);mx=max(mx,z[t]);}for(int t=0;t<n;++t)g=gcd(g,abs(h[t]));
            if(mn==0){if(mx>0)d.base+=w;return;}if(mx==0)return;
            H v=h;for(int t=0;t<n;++t)v[t]/=g;m[key(v)]+=w;return;
        }
        int s=signs[j]=='+'?1:-1;int cap=s>0?pc:nc;
        for(int x=-1;x<=cap;++x){h[j]=sum+s*x;self(self,j+1,h[j],exp+x+2-(s>0&&x==pc));}
    };rec(rec,0,0,0);
    for(auto [k,w]:m){H h=decode(k);auto q=m.find(key(neg(h)));I u=q==m.end()?0:q->second;bool p=firstpos(h);if(p)d.opp+=min(u,w);if(w>u)(p?d.L:d.R).push_back({transform(h),w-u});}
    auto order=[](const Ray&a,const Ray&b){if(a.w!=b.w)return a.w>b.w;return a.h<b.h;};
    sort(d.L.begin(),d.L.end(),order);sort(d.R.begin(),d.R.end(),order);return d;
}
// Exact compatibility by intersecting the rational lower and upper bounds on lambda.
bool compatible(const H&a,const H&b){
    int ln=0,ld=1,un=1,ud=0;
    for(int j=0;j<dim;++j){int x=a[j],y=b[j];
        if(y==0){if(x<0)return false;}
        else if(y>0){if(x<0&&(-x)*ld>ln*y){ln=-x;ld=y;}}
        else{if(x<=0)return false;if(ud==0||x*ud<un*(-y)){un=x;ud=-y;}}
        if(ud&&ln*ud>un*ld)return false;
    }return true;
}
// Independent checker: choose the largest lower endpoint, or half the smallest
// positive upper endpoint if the lower endpoint is zero. Directly test all inequalities.
bool verify(const H&a,const H&b){
    int p=0,q=1;for(int j=0;j<dim;++j)if(a[j]<0){if(b[j]<=0)return false;if((-a[j])*q>p*b[j]){p=-a[j];q=b[j];}}
    if(p==0){p=1;q=1;for(int j=0;j<dim;++j)if(b[j]<0){if(a[j]<=0)return false;if(a[j]*q<p*(-b[j])){p=a[j];q=-b[j];}}}
    if(p<=0)return false;for(int j=0;j<dim;++j)if(q*a[j]+p*b[j]<0)return false;return true;
}
struct Edge{int v,rev; I cap;};
struct Flow{
    vector<vector<Edge>> g;vector<int>lev,it;int S,T;I total=0;
    Flow(int N):g(N),lev(N),it(N),S(N-2),T(N-1){}
    void add(int u,int v,I c){int a=g[u].size(),b=g[v].size();g[u].push_back({v,b,c});g[v].push_back({u,a,0});}
    bool bfs(){fill(lev.begin(),lev.end(),-1);queue<int>q;q.push(S);lev[S]=0;while(!q.empty()){int u=q.front();q.pop();for(auto&e:g[u])if(e.cap>0&&lev[e.v]<0){lev[e.v]=lev[u]+1;q.push(e.v);}}return lev[T]>=0;}
    I dfs(int u,I lim){if(u==T)return lim;for(int &i=it[u];i<(int)g[u].size();++i){auto&e=g[u][i];if(e.cap&&lev[e.v]==lev[u]+1){I f=dfs(e.v,min(lim,e.cap));if(f){e.cap-=f;g[e.v][e.rev].cap+=f;return f;}}}return 0;}
    void run(I target){while(total<target&&bfs()){fill(it.begin(),it.end(),0);while(total<target){I f=dfs(S,target-total);if(!f)break;total+=f;}}}
};
// Orthant queries in ratios b_j/b_t, with b_t>0.  Every compatible
// pair has a witness lambda=-a_t/b_t for some negative coordinate t of a.
struct RatioTree {
    struct Node { int l,r,left=-1,right=-1,parent=-1,active=0,first=INT32_MAX; array<int16_t,MAXN> mx{}; array<uint16_t,MAXN> den{}; };
    int t; const vector<Ray>&B; vector<int> ids,leaf; vector<Node> nodes;
    RatioTree(int pivot,const vector<Ray>&b):t(pivot),B(b),leaf(b.size(),-1){for(int j=0;j<(int)b.size();++j)if(b[j].h[t]>0)ids.push_back(j); if(!ids.empty())build(0,ids.size(),-1,0);}
    bool less(int j,int k,int z)const{return B[j].h[z]*B[k].h[t]<B[k].h[z]*B[j].h[t];}
    int build(int l,int r,int par,int depth){int u=nodes.size();nodes.push_back({});nodes[u].l=l;nodes[u].r=r;nodes[u].parent=par;
        for(int z=0;z<dim;++z){int best=ids[l];for(int i=l+1;i<r;++i)if(less(best,ids[i],z))best=ids[i];nodes[u].mx[z]=B[best].h[z];nodes[u].den[z]=B[best].h[t];}
        if(r-l<=16){for(int i=l;i<r;++i)leaf[ids[i]]=u;return u;}
        int z=depth%(dim-1);if(z>=t)++z;int m=(l+r)/2;
        nth_element(ids.begin()+l,ids.begin()+m,ids.begin()+r,[&](int a,int b){return less(a,b,z);});
        int v=build(l,m,u,depth+1),w=build(m,r,u,depth+1);nodes[u].left=v;nodes[u].right=w;return u;
    }
    void refresh(int u,const vector<char>&on){Node &z=nodes[u];z.active=0;z.first=INT32_MAX;
        if(z.left<0){for(int i=z.l;i<z.r;++i)if(on[ids[i]]){++z.active;z.first=min(z.first,ids[i]);}}
        else{auto &v=nodes[z.left],&w=nodes[z.right];z.active=v.active+w.active;z.first=min(v.first,w.first);}}
    void reset(const vector<char>&on){for(int u=(int)nodes.size()-1;u>=0;--u)refresh(u,on);}
    void remove(int j,const vector<char>&on){for(int u=leaf[j];u>=0;u=nodes[u].parent)refresh(u,on);}
    void query(int u,const H&a,const vector<char>&on,int k,vector<int>&out)const{
        if(u<0||out.size()>=(size_t)k)return;auto&z=nodes[u];if(!z.active)return;int p=-a[t];assert(p>0);
        for(int j=0;j<dim;++j)if(p*z.mx[j]+a[j]*z.den[j]<0)return;
        if(z.left<0){for(int i=z.l;i<z.r&&out.size()<(size_t)k;++i){int v=ids[i];if(!on[v])continue;auto&b=B[v].h;bool ok=true;for(int j=0;j<dim;++j)if(p*b[j]+a[j]*b[t]<0){ok=false;break;}if(ok&&find(out.begin(),out.end(),v)==out.end())out.push_back(v);}return;}
        int v=z.left,w=z.right;if(nodes[v].first>nodes[w].first)swap(v,w);query(v,a,on,k,out);query(w,a,on,k,out);
    }
};
I solve(const Data&d,I goal,int k){
    const int a=d.L.size(),b=d.R.size(),v=a+b;Flow f(v+2);
    if(goal<=0)return 0;
    for(int i=0;i<a;++i)f.add(v,i,d.L[i].w);
    for(int j=0;j<b;++j)f.add(a+j,v+1,d.R[j].w);
    vector<RatioTree> trees;trees.reserve(dim);for(int t=0;t<dim;++t)trees.emplace_back(t,d.R);
    vector<char> on(b,1);for(auto&t:trees)t.reset(on);
    auto findpairs=[&](const H&h,int k){vector<int>out;for(int t=0;t<dim&&out.size()<(size_t)k;++t)if(h[t]<0&&!trees[t].nodes.empty())trees[t].query(0,h,on,k,out);return out;};
    vector<int> order(a);iota(order.begin(),order.end(),0);
    vector<int> severity(a);for(int i=0;i<a;++i)for(int j=0;j<dim;++j)severity[i]+=d.L[i].h[j]<0?2:d.L[i].h[j]==0?1:0;
    stable_sort(order.begin(),order.end(),[&](int i,int j){return severity[i]>severity[j];});
    long long edges=0;int rounds=0;
    for(int i:order){if(f.total>=goal)break;auto &se=f.g[v][i];while(se.cap&&f.total<goal){auto js=findpairs(d.L[i].h,1);if(js.empty())break;int j=js[0];assert(on[j]&&f.g[a+j][0].cap>0);I z=min({se.cap,f.g[a+j][0].cap,goal-f.total});f.add(i,a+j,DEN);auto &te=f.g[a+j][0];auto &e=f.g[i].back();e.cap-=z;f.g[a+j][e.rev].cap+=z;se.cap-=z;f.g[i][se.rev].cap+=z;te.cap-=z;f.g[v+1][te.rev].cap+=z;f.total+=z;++edges;if(!te.cap){on[j]=0;for(auto&t:trees)t.remove(j,on);}}}
    cerr<<" greedy="<<f.total;
    if(f.total<goal){f.run(goal);if(f.total<goal)assert(!f.bfs());}
    while(f.total<goal){for(int j=0;j<b;++j)on[j]=f.lev[a+j]<0;for(auto&t:trees)t.reset(on);
        long long added=0;for(int i=0;i<a;++i)if(f.lev[i]>=0){for(int j:findpairs(d.L[i].h,k)){f.add(i,a+j,DEN);++added;}}
        if(!added)break;edges+=added;++rounds;f.run(goal);if(f.total<goal)assert(!f.bfs());
    }
    // Exact independent primal witness: every used pairing meets the ray
    // inequality, and all row/column capacity constraints hold.
    vector<I>u(a),w(b);I total=0;
    for(int i=0;i<a;++i)for(auto&e:f.g[i])if(a<=e.v&&e.v<v){I p=f.g[e.v][e.rev].cap;if(!p)continue;int j=e.v-a;assert(verify(d.L[i].h,d.R[j].h));u[i]+=p;w[j]+=p;total+=p;}
    for(int i=0;i<a;++i)assert(u[i]<=d.L[i].w);for(int j=0;j<b;++j)assert(w[j]<=d.R[j].w);assert(total==f.total);
    cerr<<" rounds="<<rounds<<" edges="<<edges;return total;
}
int main(int argc,char**argv){
    if(argc!=6&&(argc<7||(argc-7)%2)){cerr<<"usage: geo n first last positive_cap negative_cap\n";return 2;}
    n=atoi(argv[1]);if(const char* x=getenv("GAP_BAND"))band=atoi(x);dominant=getenv("GAP_DOMINANT")!=nullptr;dim=band>=0&&!dominant?2*(n-1):n;assert(dim<=MAXN&&n<=8&&band<=100);int first=atoi(argv[2]),last=atoi(argv[3]),pc=atoi(argv[4]),nc=atoi(argv[5]);assert(n>0&&n<=MAXN&&first>=0&&last<=1<<n&&first<last&&pc>=1&&nc>=1&&n*max(pc,nc)<128);
    string splitstr; for(int j=7;j<argc;j+=2){int si=atoi(argv[j]),sj=atoi(argv[j+1]);assert(si>=0&&sj>=0&&si<n&&sj<n&&si!=sj);splits.push_back({si,sj});splitstr+=to_string(si)+","+to_string(sj)+";";} I target=(DEN-(DEN>>(2*n)))/3; if(const char* x=getenv("TARGET_PPM")){target=(I)(((__int128)DEN*atoll(x)+999999)/1000000);}int fails=0;
    for(int m=first;m<last;++m){signs="";for(int j=n-1;j>=0;--j)signs+=(m>>j&1)?'-':'+';auto d=build(pc,nc);cerr<<m<<" "<<signs<<" base="<<d.base<<" opposite="<<d.opp<<" rays="<<d.L.size()<<","<<d.R.size();if(argc>=7){size_t lim=stoul(argv[6]);if(d.L.size()>lim)d.L.resize(lim);if(d.R.size()>lim)d.R.resize(lim);}I lm=0,rm=0;for(auto&r:d.L)lm+=r.w;for(auto&r:d.R)rm+=r.w;cerr<<" maxmargin="<<d.base+d.opp+min(lm,rm)-target<<" Lmass="<<lm<<" Rmass="<<rm;I gain=solve(d,target-d.base-d.opp,8);I total=d.base+d.opp+gain;cerr<<" gain="<<gain<<" margin="<<total-target<<"\n";cout<<m<<" "<<signs<<" "<<pc<<" "<<nc<<" "<<(band>=0?(dominant?"dom":"band")+to_string(band):(splitstr.empty()?"none":splitstr))<<" "<<total<<" "<<target<<" "<<(total>=target?"PASS":"FAIL")<<endl;fails+=(total<target);}
    return fails?1:0;
}
