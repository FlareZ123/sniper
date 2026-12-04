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
void witness(int n,int s,int K,int t,const vector<int>& p){
    int r=s/K,H=(r+1)*t,G=(K+1)*H,q=0;
    for(int x:p)if(x>n)q++;
    int m=n-s-q,sc=0,mc=0;
    vector<int> base(G,-1);
    for(int z=0;z<G;z+=t)if(z%H)base[z]=-2;
    for(int j=0;j<q;j++)base[j*H]=n-q+j;
    int shorts=count(base.begin(),base.end(),-2),medium=count(base.begin(),base.end(),-1);
    if(m==0&&medium)throw runtime_error("no medium");
    int blocks=lcm(s/gcd(s,shorts),m?m/gcd(m,medium):1);
    vector<int>w;for(int j=0;j<blocks;j++)for(int x:base){
        if(x==-2){x=sc;sc=(sc+1)%s;}
        else if(x==-1){x=s+mc;mc=(mc+1)%m;}
        w.push_back(x);
    }
    verify_word(p,w);
}
int main(int argc,char**argv){
    int maxn=argc>1?stoi(argv[1]):8;if(maxn>128)throw runtime_error("byte cooldown limit");
    uint64_t all=0,allpos=0,allstates=0,alledges=0;
    for(int n=3;n<=maxn;n++){
        uint64_t cases=0,pos=0,states=0,edges=0;
        for(int s=1;s<n;s++)for(int K=1;K<=s;K++)if(s%K==0&&n%(s+1+K)==0){
            int t=n/(s+1+K),r=s/K,G=n+r*t,high=n+(r-1)*t;
            vector<int> p(n,n);fill(p.begin(),p.begin()+s,n-t);
            auto visit=[&](auto&&self,int i,int lo)->void{
                if(i==n){
                    if(p.back()<=high)return;
                    int q=count_if(p.begin(),p.end(),[&](int x){return x>n;});
                    bool f=p.back()<=G&&q<=K+1;
                    Check c(p);bool v=c.run();
                    if(v!=f){cerr<<"mismatch n="<<n<<" s="<<s<<" K="<<K<<" t="<<t<<" p=";for(int x:p)cerr<<x<<",";cerr<<" graph="<<v<<" formula="<<f<<'\n';exit(1);}
                    if(f)witness(n,s,K,t,p);
                    cases++;pos+=v;states+=c.color.size();edges+=c.edges;return;
                }
                for(int x=lo;x<=G+1;x++){p[i]=x;self(self,i+1,x);}
            };
            visit(visit,s,n);
        }
        cout<<"n="<<n<<" cases="<<cases<<" positive="<<pos<<" states="<<states<<" edges="<<edges<<endl;
        all+=cases;allpos+=pos;allstates+=states;alledges+=edges;
    }
    cout<<"PASS cases="<<all<<" positive="<<allpos<<" states="<<allstates<<" edges="<<alledges<<endl;
}
