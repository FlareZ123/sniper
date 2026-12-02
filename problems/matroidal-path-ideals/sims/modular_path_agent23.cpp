// Exact all-rank path-matroid recognition on modular decompositions.
// Independent endpoint-subset verifier for small graphs.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <memory>
#include <random>
#include <string>
#include <vector>
using namespace std;
constexpr int INF=1000000000;
using Mask=uint32_t;
struct Node {
    int n=1;
    vector<shared_ptr<Node>> ch;
    vector<vector<int>> edge;
    vector<int> d; // pc(B) minimum, keyed by s,p,b,U,e
    vector<int> stride, word;
    map<vector<int>,int> cache;
    Node() {d.assign(2*2*2*8*2,INF);}
    Node(vector<shared_ptr<Node>> a,vector<vector<int>> adj):n(0),ch(move(a)),edge(move(adj)) {
        for(auto c:ch)n+=c->n;
        d.assign((n+1)*(n+1)*(n+1)*8*2,INF);
    }
    int idx(int s,int p,int b,int U,int e)const {return ((((s*(n+1)+p)*(n+1)+b)*8+U)*2+e);}
    int get(int s,int p,int b,int U,int e)const {return d[idx(s,p,b,U,e)];}
    void put(int s,int p,int b,int U,int e,int z){int &a=d[idx(s,p,b,U,e)];a=min(a,z);}
    void words(){
        int k=ch.size(),N=1;stride.resize(k);
        for(int i=0;i<k;i++){stride[i]=N;N*=ch[i]->n+1;}
        word.assign(N,INF);word[0]=0;
        vector<int>last(N*k,INF);
        for(int r=1;r<N;r++)for(int j=0;j<k;j++)if((r/stride[j])%(ch[j]->n+1)){
            int r0=r-stride[j];int &v=last[r*k+j];
            if(!r0)v=1;
            else for(int l=0;l<k;l++)if(last[r0*k+l]<INF)v=min(v,last[r0*k+l]+!edge[l][j]);
            word[r]=min(word[r],v);
        }
    }
    int combine(vector<int>const&s,vector<int>const&p){
        int k=ch.size();
        if(k==2){if(!edge[0][1])return p[0]+p[1];return s[0]+s[1]?max({1,p[0]-s[1],p[1]-s[0]}):0;}
        vector<int>key=s;key.insert(key.end(),p.begin(),p.end());
        auto it=cache.find(key);if(it!=cache.end())return it->second;
        int best=INF;
        function<void(int,int)>visit=[&](int i,int r){if(i==k){best=min(best,word[r]);return;}for(int x=p[i];x<=s[i];x++)visit(i+1,r+x*stride[i]);};
        visit(0,0);return cache[key]=best;
    }
    void solve(){
        if(ch.empty()){
            for(int U=0;U<8;U++)for(int s=0;s<=1;s++)for(int b=0;b<=1;b++){
                int e=(!s&&bool(U&4));if(!(e&&b))put(s,s,b,U,e,b);
            }return;
        }
        for(auto c:ch)c->solve();
        int k=ch.size();if(k>2)words();
        vector<int>s(k),p(k),b(k),q(k),ctx(k);
        function<void(int)>profiles=[&](int i){
            if(i<k){for(s[i]=0;s[i]<=ch[i]->n;s[i]++)for(p[i]=(s[i]>0);p[i]<=s[i];p[i]++)profiles(i+1);return;}
            int S=0;for(int x:s)S+=x;
            int P=combine(s,p);
            for(int U=0;U<8;U++){
                for(int j=0;j<k;j++){
                    ctx[j]=0;if(s[j]==ch[j]->n)continue;
                    int pj=p[j];s[j]++;
                    for(int delta=-1;delta<=1;delta++){
                        p[j]=pj+delta;if(p[j]<1||p[j]>s[j])continue;
                        int D=combine(s,p)-P;assert(D>=-1&&D<=1);
                        if(U&(1<<(D+1)))ctx[j]|=1<<(delta+1);
                    }
                    s[j]--;p[j]=pj;
                }
                function<void(int,int,int)>choices=[&](int j,int B,int e){
                    if(j==k){put(S,P,B,U,e,combine(b,q));return;}
                    for(b[j]=0;b[j]<=ch[j]->n;b[j]++)for(int e0=0;e0<2;e0++){
                        int v=ch[j]->get(s[j],p[j],b[j],ctx[j],e0);if(v==INF)continue;
                        q[j]=v;choices(j+1,B+b[j],e|e0);
                    }
                };choices(0,0,0);
            }
        };profiles(0);
    }
    vector<int> spectrum(){
        solve();vector<int>a(n+1);for(int t=1;t<=n;t++)if(get(0,0,t,0,0)==1){
            a[t]=1;for(int p=0;p<=2&&p<t;p++)if(get(t-1,p,t,1<<(2-p),1)==1)a[t]=-1;
        }return a;
    }
    void graph(vector<Mask>&adj,int offset=0)const{
        int k=ch.size(),off=offset;
        for(int i=0;i<k;i++){
            ch[i]->graph(adj,off);int v=off+ch[i]->n;
            for(int j=i+1;j<k;j++){
                if(edge[i][j])for(int x=off;x<off+ch[i]->n;x++)for(int y=v;y<v+ch[j]->n;y++){
                    adj[x]|=Mask(1)<<y;adj[y]|=Mask(1)<<x;
                }v+=ch[j]->n;
            }off+=ch[i]->n;
        }
    }
};
shared_ptr<Node> leaf(){return make_shared<Node>();}
shared_ptr<Node> binary(shared_ptr<Node>a,shared_ptr<Node>b,bool join){int j=join;return make_shared<Node>(vector<shared_ptr<Node>>{a,b},vector<vector<int>>{{0,j},{j,0}});}
// Canonical reduced cotree strings, with sorted children; disconnected roots are unions.
// Connected roots of order >=2 are exactly complements of disconnected cographs.
string complement(string s){for(char &c:s)if(c=='0'||c=='1')c^=1;return s;}
string canonComplement(string const&s,size_t&j){
    char c=s[j++];if(c=='v')return "v";
    assert(s[j++]=='(');vector<string>a;
    while(s[j]!=')')a.push_back(canonComplement(s,j));j++;
    sort(a.begin(),a.end());string r;r+=char(c^1);r+='(';for(auto&x:a)r+=x;r+=')';return r;
}
vector<vector<string>> cographs(int maxn){
    vector<vector<string>> all(maxn+1),connected(maxn+1);all[1]=connected[1]={"v"};
    vector<pair<int,string>> types{{1,"v"}};
    for(int n=2;n<=maxn;n++){
        vector<string>parts;
        function<void(int,int)>gen=[&](int left,int start){
            if(!left){if(parts.size()<2)return;auto sorted=parts;sort(sorted.begin(),sorted.end());string r="0(";for(auto&s:sorted)r+=s;r+=')';all[n].push_back(r);size_t pos=0;connected[n].push_back(canonComplement(r,pos));return;}
            for(int i=start;i<(int)types.size();i++){if(types[i].first>left)break;parts.push_back(types[i].second);gen(left-types[i].first,i);parts.pop_back();}
        };gen(n,0);all[n].insert(all[n].end(),connected[n].begin(),connected[n].end());
        sort(all[n].begin(),all[n].end());assert(adjacent_find(all[n].begin(),all[n].end())==all[n].end());
        for(auto&s:connected[n])types.emplace_back(n,s);
    }return all;
}
shared_ptr<Node> parse(string const&s,size_t&j){
    char c=s[j++];if(c=='v')return leaf();assert(s[j++]=='(');
    auto t=parse(s,j);while(s[j]!=')')t=binary(t,parse(s,j),c=='1');j++;return t;
}
vector<int> brute(Node const&g,uint64_t &sets,uint64_t &queries){
    int n=g.n;Mask lim=Mask(1)<<n;vector<Mask>adj(n),end(lim);g.graph(adj);vector<vector<Mask>>bases(n+1);vector<char>has(lim);
    for(int i=0;i<n;i++)end[Mask(1)<<i]=Mask(1)<<i;
    for(Mask m=1;m<lim;m++){sets++;if(!end[m])continue;has[m]=1;bases[__builtin_popcount(m)].push_back(m);
        for(Mask e=end[m];e;e&=e-1){int v=__builtin_ctz(e);for(Mask a=adj[v]&~m;a;a&=a-1){Mask b=a&-a;end[m|b]|=b;}}}
    vector<int>res(n+1);for(int t=1;t<=n;t++)if(!bases[t].empty()){
        res[t]=1;vector<char>sup(lim);for(Mask m:bases[t])sup[m]=1;
        for(int i=0;i<n;i++)for(Mask m=0;m<lim;m++)if(m&(Mask(1)<<i))sup[m]|=sup[m^(Mask(1)<<i)];
        for(Mask a:bases[t]){for(Mask x=a;x;x&=x-1){queries++;Mask S=a^(x&-x),bad=0;for(Mask y=(lim-1)^a;y;y&=y-1)if(!has[S|(y&-y)])bad|=y&-y;if(sup[S|bad]){res[t]=-1;break;}}if(res[t]<0)break;}
    }return res;
}
shared_ptr<Node> randomGraph(int n,mt19937_64&rng){
    if(n==1)return leaf();int k=2+rng()%min(4,n-1);vector<int>sizes(k,1);for(int i=k;i<n;i++)sizes[rng()%k]++;
    vector<shared_ptr<Node>>ch;for(int s:sizes)ch.push_back(randomGraph(s,rng));
    vector<vector<int>>edge(k,vector<int>(k));for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)edge[i][j]=edge[j][i]=rng()%2;
    return make_shared<Node>(move(ch),move(edge));
}
int main(int argc,char**argv){
    int maxn=argc>1?stoi(argv[1]):10;assert(maxn<=12);
    auto all=cographs(maxn);uint64_t sets=0,queries=0,ranks=0,graphs=0;
    for(int n=1;n<=maxn;n++){for(auto&s:all[n]){
        size_t pos=0;auto t=parse(s,pos);assert(pos==s.size()&&t->n==n);auto got=t->spectrum();auto want=brute(*t,sets,queries);
        assert(got==want);ranks+=n;graphs++;
        for(int i=2;i<n;i++)if(got[i]==1){if(i%2==0)for(int j=i+1;j<=n;j++)assert(got[j]!=-1);if(got[i+1]==1)for(int j=i+2;j<=n;j++)assert(got[j]!=-1);}
    }cout<<"cographs order "<<n<<": "<<all[n].size()<<" PASS\n";}
    cout<<"Cographs: "<<graphs<<", ranks "<<ranks<<", subsets "<<sets<<", exchange queries "<<queries<<"\n";
    sets=queries=ranks=graphs=0;mt19937_64 rng(23031202);
    for(int n=2;n<=12;n++)for(int i=0;i<100;i++){auto t=randomGraph(n,rng);auto got=t->spectrum();auto want=brute(*t,sets,queries);assert(got==want);graphs++;ranks+=n;}
    cout<<"General substitutions: "<<graphs<<", ranks "<<ranks<<", subsets "<<sets<<", exchange queries "<<queries<<" PASS\n";
}
