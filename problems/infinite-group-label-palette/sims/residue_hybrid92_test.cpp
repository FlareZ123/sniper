// Literal construction diagnostics for residue_hybrid92.cpp. Compile with assertions.
// g++ -std=c++17 -O3 residue_hybrid92_test.cpp -o test && ./test
#define main certificate_main
#include "residue_hybrid92.cpp"
#undef main
#include <functional>
#include <random>
#include <tuple>
struct Graph {
    vector<array<int,3>> edge; // endpoints, colour (-1 until allocated)
    vector<vector<int>> inc,child;
    vector<int> profile;
    int vertex(){int v=inc.size();inc.push_back({});child.push_back({});profile.push_back(-1);return v;}
    int link(int u,int v){assert(u!=v);int i=edge.size();edge.push_back({u,v,-1});inc[u].push_back(i);inc[v].push_back(i);return i;}
    void paint(int i,int c){assert(c>=0&&c<3);assert(edge[i][2]==-1||edge[i][2]==c);edge[i][2]=c;}
    int other(int i,int u){auto e=edge[i];assert(e[0]==u||e[1]==u);return e[0]==u?e[1]:e[0];}
    int deg(int v)const{return inc[v].size();}
    int nb(int v)const{return child[v].size();}
    int res(int v)const{return deg(v)%Q;}
    int cap(int v)const{return min(3,nb(v));}
    array<int,3> counts(int v)const{array<int,3>a{};for(int i:inc[v]){assert(edge[i][2]>=0);a[edge[i][2]]++;}return a;}
    array<int,3> desired(int v)const{auto p=Pts[profile[v]];array<int,3>a{};a[p.b]=deg(v)-p.x-p.y;a[(p.b+1)%3]=p.x;a[(p.b+2)%3]=p.y;assert(a[p.b]>=0);return a;}
};
struct Path{vector<int> v,edge;};
struct Bundle{int u,v,directEdge=-1,label;vector<int> ordinary,eligible;};
struct Instance{
    Graph g;vector<Path> paths;vector<Bundle> bundles;vector<int> connectors,anchors;
    vector<array<int,2>> parentBundles;mt19937 rng;
    explicit Instance(unsigned seed):rng(seed){}
    int rnd(int n){return rng()%n;}
    void tree(int v,int depth){if(depth==0)return;int n=rnd(4);for(int i=0;i<n;i++){int w=g.vertex(),e=g.link(v,w);g.child[v].push_back(e);tree(w,depth-1);}}
    void branches_at(int v,int n){for(int i=0;i<n;i++){int w=g.vertex(),e=g.link(v,w);g.child[v].push_back(e);tree(w,rnd(4));}}
    int path(int u,int v,int len,bool decorated){Path p;p.v.push_back(u);for(int i=1;i<len;i++){int w=g.vertex();p.v.push_back(w);if(decorated){int n=len==2?1+rnd(7):rnd(6);branches_at(w,n);if(n)anchors.push_back(w);}}p.v.push_back(v);for(int i=0;i<len;i++)p.edge.push_back(g.link(p.v[i],p.v[i+1]));int k=paths.size();paths.push_back(move(p));return k;}
    int bundle(int u,int v){Bundle b;b.u=u;b.v=v;int d=rnd(2),l=rnd(10),e=(d==0&&l<=2)?1+rnd(2):1;
        if(d)b.directEdge=g.link(u,v);for(int i=0;i<l;i++)b.ordinary.push_back(path(u,v,2,false));for(int i=0;i<e;i++)b.eligible.push_back(path(u,v,2+rnd(8),true));
        auto lab=array<int,3>{d,min(3,l),e};b.label=find(labels.begin(),labels.end(),lab)-labels.begin();assert(b.label<L);int k=bundles.size();bundles.push_back(move(b));return k;}
    void generate(int n){for(int i=0;i<n;i++){assert(g.vertex()==i);anchors.push_back(i);}for(int i=0;i<n;i++)branches_at(i,rnd(9));
        bundle(0,1);vector<array<int,2>> support{{0,1}};parentBundles.resize(n);
        for(int v=2;v<n;v++){auto[u,w]=support[rnd(support.size())];int a=bundle(u,v),b=bundle(w,v);parentBundles[v]={a,b};support.push_back({u,v});support.push_back({w,v});}
        int nlong=rnd(n+3);for(int i=0;i<nlong;i++){int u=anchors[rnd(anchors.size())],v=anchors[rnd(anchors.size())];connectors.push_back(path(u,v,4+rnd(10),true));}}
    // Recover exact representative colour list realizing a one-profile marker load.
    vector<int> one_witness(const P&p,const vector<vector<int>>& choices,int target){vector<int> answer;
        function<bool(int,int,int)> go=[&](int h,int x,int y){if(h==(int)choices.size())return code(x,y)==target;
            for(int c:choices[h]){int a=x+(c==(p.b+1)%3),b=y+(c==(p.b+2)%3);if(a>target/B||b>target%B)continue;answer.push_back(c);if(go(h+1,a,b))return true;answer.pop_back();}return false;};assert(go(0,0,0));return answer;}
    void paint_branches(int v,int target){auto p=Pts[g.profile[v]];vector<int>good;for(int z=0;z<3;z++)if(safe(p,{z}))good.push_back(z);int r=g.cap(v);auto cs=one_witness(p,vector<vector<int>>(r,good),target);for(int i=0;i<g.nb(v);i++)g.paint(g.child[v][i],i<r?cs[i]:p.b);}
    void ports(int k,int a,int b){auto&p=paths[k];g.paint(p.edge.front(),a);g.paint(p.edge.back(),b);}
    // Recover two-profile root ports from a checked exact load.
    void root_witness(const Bundle&b,int target){int i=g.profile[b.u],j=g.profile[b.v];auto p=Pts[i],q=Pts[j];auto[d,l,e]=labels[b.label];using Pair=array<int,2>;
        vector<Pair> ord,elig,dirs;for(int a=0;a<3;a++)for(int z=0;z<3;z++){if(safe(p,{a,z})&&safe(q,{a,z}))ord.push_back({a,z});if(eligible(i,j,a,z))elig.push_back({a,z});}for(int a=0;a<3;a++)dirs.push_back({a,a});
        vector<vector<Pair>> choices;for(int h=0;h<d;h++)choices.push_back(dirs);for(int h=0;h<l;h++)choices.push_back(ord);for(int h=0;h<e;h++)choices.push_back(elig);vector<Pair> answer;
        function<bool(int,int)> go=[&](int h,int z){if(h==(int)choices.size())return z==target;for(auto a:choices[h]){int v=pairadd(p,q,z,portload(p,a[0])*K+portload(q,a[1]));if(v<0)continue;answer.push_back(a);if(go(h+1,v))return true;answer.pop_back();}return false;};assert(go(0,0));int h=0;
        if(d)g.paint(b.directEdge,answer[h++][0]);for(int k=0;k<(int)b.ordinary.size();k++){if(k<l){auto a=answer[h++];ports(b.ordinary[k],a[0],a[1]);}else ports(b.ordinary[k],p.b,q.b);}for(int k:b.eligible){auto a=answer[h++];ports(k,a[0],a[1]);}assert(h==(int)answer.size());}
    void root(){auto b=bundles[0];int r=g.cap(0),s=g.cap(1);for(int i:byres[g.res(0)])for(int j:byres[g.res(1)])if(related(i,j))for(int z:Root[i][j][b.label]){auto p=Pts[i],q=Pts[j];int u=z/K,v=z%K,x=code(p.x-u/B,p.y-u%B),y=code(q.x-v/B,q.y-v%B);if((A(i,r)&(1ULL<<x))&&(A(j,s)&(1ULL<<y))){g.profile[0]=i;g.profile[1]=j;root_witness(b,z);paint_branches(0,x);paint_branches(1,y);return;}}assert(false);}
    void child_witness(const Bundle&b,int target){int i=g.profile[b.u],k=g.profile[b.v];auto p=Pts[i],q=Pts[k];auto[d,l,e]=labels[b.label];vector<int>ord,elig;for(int z=0;z<3;z++){if(safe(p,{p.b,z})&&safe(q,{p.b,z}))ord.push_back(z);if(eligible(i,k,p.b,z))elig.push_back(z);}vector<vector<int>> choices;for(int h=0;h<d;h++)choices.push_back({p.b});for(int h=0;h<l;h++)choices.push_back(ord);for(int h=0;h<e;h++)choices.push_back(elig);auto cs=one_witness(q,choices,target);int h=0;if(d)g.paint(b.directEdge,cs[h++]);for(int a=0;a<(int)b.ordinary.size();a++)ports(b.ordinary[a],p.b,a<l?cs[h++]:q.b);for(int a:b.eligible)ports(a,p.b,cs[h++]);assert(h==(int)cs.size());}
    void ear(int v){auto[a,b]=parentBundles[v];auto u=bundles[a],w=bundles[b];int i=g.profile[u.u],j=g.profile[w.u],r=g.cap(v);for(int k:byres[g.res(v)])if(related(i,k)&&related(j,k)){auto p=Pts[k];for(Mask x=O(i,k,u.label);x;x&=x-1){int m=__builtin_ctzll(x);for(Mask y=O(j,k,w.label);y;y&=y-1){int n=__builtin_ctzll(y),a=p.x-m/B-n/B,b=p.y-m%B-n%B;if(a<0||b<0)continue;int z=code(a,b);if(A(k,r)&(1ULL<<z)){g.profile[v]=k;child_witness(u,m);child_witness(w,n);paint_branches(v,z);return;}}}}assert(false);}
    int label_at(int v){return g.nb(v)==0?(assert(g.deg(v)==2),0):1+(g.cap(v)-1)*Q+g.res(v);}
    // Backward DP recovers actual witnesses, independent of the universal-word pruning.
    void fill_path(int id,bool connector){auto p=paths[id];int i=g.profile[p.v.front()],j=g.profile[p.v.back()];assert(i>=0&&j>=0);int a=g.edge[p.edge.front()][2],e=g.edge[p.edge.back()][2];if(connector){a=Pts[i].b;e=Pts[j].b;ports(id,a,e);assert(bit(Long[3*j+e],3*i+a));}
        int n=p.v.size()-2;assert(n>=1);if(n>=2&&!connector&&!bit(Two[3*j+e],3*i+a)){reverse(p.v.begin(),p.v.end());reverse(p.edge.begin(),p.edge.end());swap(i,j);swap(a,e);}
        vector<int> lab;for(int h=1;h<=n;h++)lab.push_back(label_at(p.v[h]));vector<Bits> reach(n+1);reach[n]=accept(3*j+e);for(int h=n-1;h>=0;h--)reach[h]=pre(lab[h],reach[h+1]);int state=3*i+a;assert(bit(reach[0],state));
        for(int h=0;h<n;h++){int t=0;while(t<NS&&!(bit(Trans[lab[h]][state],t)&&bit(reach[h+1],t)))t++;assert(t<NS);auto s=States[t];int v=p.v[h+1],in=States[state].port,out=s.port;g.paint(p.edge[h],in);g.paint(p.edge[h+1],out);
            if(s.p>=0){assert(g.profile[v]<0);g.profile[v]=s.p;auto q=Pts[s.p];int x=q.x-(in==(q.b+1)%3)-(out==(q.b+1)%3),y=q.y-(in==(q.b+2)%3)-(out==(q.b+2)%3);assert(x>=0&&y>=0);paint_branches(v,code(x,y));}else assert(g.nb(v)==0&&g.deg(v)==2);
            state=t;}assert(bit(accept(3*j+e),state));}
    static bool prim(const array<int,3>&a,const array<int,3>&b){return gcd3(a[0]-b[0],a[1]-b[1],a[2]-b[2])==1;}
    void unique_tree(int v,int incoming,int parentIncoming){assert(incoming!=parentIncoming);int c=3-incoming-parentIncoming;for(int e:g.child[v]){g.paint(e,c);unique_tree(g.other(e,v),c,incoming);}}
    void fill_branch(int v,int edge){int z=g.edge[edge][2],w=g.other(edge,v),k=g.nb(w);if(k==0)return;auto target=g.desired(v);int a=(z+1)%3,b=(z+2)%3;bool done=false;for(int h=0;h<=k;h++){array<int,3> cs{};cs[z]=1;cs[a]=h;cs[b]=k-h;if(!prim(target,cs))continue;for(int i=0;i<k;i++){int e=g.child[w][i],c=i<h?a:b;g.paint(e,c);unique_tree(g.other(e,w),c,z);}done=true;break;}if(!done){assert(k==1);array<int,3> cs{};cs[z]=2;assert(prim(target,cs));int e=g.child[w][0],t=g.other(e,w);g.paint(e,z);for(int e:g.child[t]){g.paint(e,a);unique_tree(g.other(e,t),a,z);}}}
    long long solve(int n){root();for(int v=2;v<n;v++)ear(v);for(auto&b:bundles)for(int k:b.eligible)fill_path(k,false);for(int k:connectors)fill_path(k,true);for(int v:anchors){assert(g.profile[v]>=0);for(int e:g.child[v])fill_branch(v,e);}vector<array<int,3>> cs;for(int v=0;v<(int)g.inc.size();v++){cs.push_back(g.counts(v));if(g.profile[v]>=0)assert(cs.back()==g.desired(v));}for(auto e:g.edge)assert(prim(cs[e[0]],cs[e[1]]));return g.edge.size();}
};
int main(){certificate_main();long long edges=0,vertices=0;for(unsigned i=0;i<300;i++){Instance a(9201000+i);int n=2+a.rnd(16);a.generate(n);edges+=a.solve(n);vertices+=a.g.inc.size();}cout<<"PASS 300 literal graphs, "<<vertices<<" vertices, "<<edges<<" primitive edges\n";}
