#include <algorithm>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <unordered_map>
#include <vector>
using namespace std;
// Exact cooldown graph, quotienting only permutations within identical periods.
struct Check {
    vector<int> p, begin, end;
    unordered_map<string,uint8_t> color;
    uint64_t edges=0;
    Check(vector<int> a): p(move(a)) {
        for(int i=0;i<(int)p.size();) {
            int j=i+1; while(j<(int)p.size() && p[j]==p[i]) ++j;
            begin.push_back(i); end.push_back(j); i=j;
        }
    }
    string pack(const vector<int>& x) const { return string(x.begin(),x.end()); }
    bool dfs(vector<int> x) {
        string k=pack(x); auto it=color.find(k);
        if(it!=color.end()) return it->second==1;
        color.emplace(k,1);
        for(size_t j=0;j<begin.size();++j) {
            int i=begin[j]; if(x[i]) continue;
            vector<int> y=x; for(int& v:y) if(v) --v;
            y[i]=p[i]-1; sort(y.begin()+i,y.begin()+end[j]);
            ++edges; if(dfs(move(y))) return true;
        }
        color[k]=2; return false;
    }
    bool run() { return dfs(vector<int>(p.size(),0)); }
};
void verify_word(const vector<int>& p,const vector<int>& w) {
    for(int i=0;i<(int)p.size();i++) {
        vector<int> pos;for(int j=0;j<(int)w.size();j++)if(w[j]==i)pos.push_back(j);
        for(int j=0;j<(int)pos.size();j++) {
            int next=j+1<(int)pos.size()?pos[j+1]:pos[0]+(int)w.size();
            if(next-pos[j]<p[i]) throw runtime_error("bad cyclic gap");
        }
    }
}
// All real times are represented after multiplication by s=Kr.
void witness(int n,int s,int t,int K,const vector<int>& p){
    int r=s/K,h=s+r,q=count_if(p.begin(),p.end(),[&](int x){return x>n;});
    int den=s,D=max(s*(p.back()-n),r*(n-(K+1)*t)),L=s*n+D,d=D/r;
    int m=n-s-q;vector<int> g(h,d),k(h,0);
    for(int j=0;j<q;j++)k[j*r]=j+1,g[j*r]+=d;
    int rem=L-accumulate(g.begin(),g.end(),0);
    if(rem<0||d<den)throw runtime_error("negative slack or short gap");
    for(int j=0;j<h;j+=r){int v=min(rem,s*t-(k[j]?d:0));g[j]+=v;rem-=v;}
    if(rem)throw runtime_error("insufficient slack");
    vector<int> base(L,-1);int x=0;
    for(int z=0;z<s;z++)for(int j=0;j<h;j++){
        int y=x/den;if(base[y]!=-1)throw runtime_error("short collision");base[y]=-2;
        if(k[j]){int i=(x+d)/den;if(base[i]!=-1)throw runtime_error("long collision");base[i]=n-q+k[j]-1;}
        x+=g[j];
    }
    if(x!=s*L)throw runtime_error("period mismatch");
    int ns=count(base.begin(),base.end(),-2),nm=count(base.begin(),base.end(),-1);
    if(!m&&nm)throw runtime_error("no medium");
    int blocks=lcm(s/gcd(s,ns),m?m/gcd(m,nm):1),sc=0,mc=0;vector<int>w;
    for(int b=0;b<blocks;b++)for(int v:base){
        if(v==-2){v=sc;sc=(sc+1)%s;}else if(v==-1){v=s+mc;mc=(mc+1)%m;}w.push_back(v);
    }
    verify_word(p,w);
}
bool formula(int n,int s,int t,int K,const vector<int>&p){int r=s/K,q=count_if(p.begin(),p.end(),[&](int x){return x>n;});return !q||(q<=K+1&&p.back()<=n+r*t&&(q+s)*(p.back()-n)<=r*n);}
int main(int argc,char**argv){
    int maxn=argc>1?stoi(argv[1]):13;if(maxn>128)throw runtime_error("byte cooldown limit");
    uint64_t all=0,allpos=0,allstates=0,alledges=0;
    for(int n=5;n<=maxn;n++)for(int s=2;s<n;s++)for(int t=1;(s+1)*t<n;t++){
        int E=n-(s+1)*t,K=(E+t-1)/t;if(K>s||s%K)continue;
        int r=s/K,low=n+(r-1)*t+1,cap=n+r*n/(s+K+1);
        uint64_t cases=0,pos=0,states=0,edges=0;
        vector<vector<int>> test;
        auto make=[&](int q,int P,bool all){vector<int> p(n,n);fill(p.begin(),p.begin()+s,n-t);fill(p.end()-q,p.end(),all?P:low);p.back()=P;return p;};
        test.push_back(make(K,n+r*t,true));
        test.push_back(make(K+1,cap,true));
        test.push_back(make(1,n+r*t+1,false));
        if(K+2<=n-s)test.push_back(make(K+2,low,false));
        if(cap<n+r*t)test.push_back(make(K+1,cap+1,false));
        for(auto p:test){
            Check c(p);bool v=c.run(),f=formula(n,s,t,K,p);
            if(v!=f){cerr<<"mismatch n="<<n<<" s="<<s<<" t="<<t<<" K="<<K<<" p=";for(int x:p)cerr<<x<<",";cerr<<" graph="<<v<<" formula="<<f<<'\n';exit(1);}
            if(f)witness(n,s,t,K,p);
            cases++;pos+=v;states+=c.color.size();edges+=c.edges;
        }
        cout<<"n="<<n<<" s="<<s<<" t="<<t<<" K="<<K<<" cases="<<cases<<" positive="<<pos<<" states="<<states<<" edges="<<edges<<endl;
        all+=cases;allpos+=pos;allstates+=states;alledges+=edges;
    }
    cout<<"PASS cases="<<all<<" positive="<<allpos<<" states="<<allstates<<" edges="<<alledges<<endl;
}
