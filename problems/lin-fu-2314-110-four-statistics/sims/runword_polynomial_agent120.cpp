// Exact rational identity certificate for the two fixed-descent automata.
#include <iostream>
#include <fstream>
#include <vector>
#include <unordered_map>
#include <boost/multiprecision/cpp_int.hpp>
#include <cstdint>
#include <cassert>
#include <chrono>
#include <stdexcept>
using namespace std;
using U=__uint128_t;
using boost::multiprecision::cpp_int;
using M=unordered_map<uint64_t,U>;
struct Edge{int dst;uint64_t w;};
struct Node{int acc,loop;vector<Edge> edges;};
constexpr int B=6;
constexpr uint64_t mask=(1ULL<<B)-1;
uint64_t key(int l,int x,int y,int z,int a,int b){
    return uint64_t(l)|(uint64_t(x)<<B)|(uint64_t(y)<<(2*B))|
        (uint64_t(z)<<(3*B))|(uint64_t(a)<<(4*B))|(uint64_t(b)<<(5*B));
}
void add(M& m,uint64_t k,U v){
    U &u=m[k];U s=u+v;
    if(s<u)throw runtime_error("integer overflow");
    u=s;
}
M readcompute(const string& filename){
    ifstream f(filename);int n;
    if(!(f>>n)||n<1)throw runtime_error("bad graph");
    vector<Node> G(n);vector<int> depth(n);
    for(int i=0;i<n;++i){
        int ne;f>>G[i].acc>>G[i].loop>>ne;
        assert(G[i].acc==0||G[i].acc==1);
        assert(G[i].loop>=0&&G[i].loop<=2&&ne>=0);
        for(int e=0;e<ne;++e){
            int j,x,y,z;f>>j>>x>>y>>z;
            assert(j>=0&&j<i&&x>=0&&x<=1&&y>=0&&y<=1&&z>=0&&z<=1);
            G[i].edges.push_back({j,key(1,x,y,z,0,0)});
            depth[i]=max(depth[i],depth[j]+1);
        }
    }
    assert(f&&depth.back()<63);
    vector<M> p(n);p[n-1][0]=1;M out;size_t total=0,peak=0;
    for(int i=n-1;i>=0;--i){
        M& q=p[i];assert(!q.empty());
        uint64_t loop=G[i].loop==1?key(0,0,0,0,1,0):
                      G[i].loop==2?key(0,0,0,0,0,1):0;
        if(G[i].acc)for(auto [k,v]:q)add(out,k+loop,v);
        for(auto e:G[i].edges)for(auto [k,v]:q)add(p[e.dst],k+loop+e.w,v);
        total+=q.size();peak=max(peak,q.size());M().swap(q);
    }
    cerr<<filename<<" states "<<n<<" signatures "<<out.size()
        <<" peak "<<peak<<" total "<<total<<endl;
    return out;
}
cpp_int asint(U v){
    cpp_int c=uint64_t(v>>64);c<<=64;c+=uint64_t(v);return c;
}
int main(int argc,char**argv){
    for(int i=1;i<argc;++i){
        int d=stoi(argv[i]);auto t=chrono::steady_clock::now();
        M p=readcompute("runword_graph_"+to_string(d)+"_p.txt"),
          q=readcompute("runword_graph_"+to_string(d)+"_i.txt");
        unordered_map<uint64_t,cpp_int> delta;int A=0,C=0;
        for(auto& m:{&p,&q})for(auto [k,v]:*m){
            A=max(A,int((k>>(4*B))&mask));
            C=max(C,int((k>>(5*B))&mask));
            delta[k]+=(m==&p?1:-1)*asint(v);
        }
        vector<vector<cpp_int>> bin(max(A,C)+1);
        for(int j=0;j<int(bin.size());++j){
            bin[j].resize(j+1);bin[j][0]=bin[j][j]=1;
            for(int r=1;r<j;++r)bin[j][r]=bin[j-1][r-1]+bin[j-1][r];
        }
        unordered_map<uint64_t,cpp_int> num;size_t diff=0;
        for(auto& [k,c]:delta){
            if(!c)continue;
            ++diff;
            int l=k&mask,x=(k>>B)&mask,y=(k>>(2*B))&mask,z=(k>>(3*B))&mask,
                a=(k>>(4*B))&mask,b=(k>>(5*B))&mask;
            for(int j=0;j<=A-a;++j)for(int r=0;r<=C-b;++r){
                assert(l+j+r<=int(mask)&&x+r<=int(mask));
                num[key(l+j+r,x+r,y,z,0,0)]+=((j+r)&1?-1:1)*c*bin[A-a][j]*bin[C-b][r];
            }
        }
        size_t bad=0;for(auto& [k,c]:num)if(c)++bad;
        cout<<"d="<<d<<" A="<<A<<" B="<<C<<" rawdiff="<<diff
            <<" numerator monomials="<<num.size()<<" nonzero="<<bad
            <<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<endl;
        if(bad)return 1;
    }
}
