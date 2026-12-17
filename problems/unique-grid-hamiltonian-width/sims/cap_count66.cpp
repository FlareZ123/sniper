#define main grid_exact_main
#include "grid_exact66.cpp"
#undef main
#include <map>
#include <boost/multiprecision/cpp_int.hpp>
using boost::multiprecision::cpp_int;
using Count=uint64_t;
using Dict=unordered_map<string,Count>;
struct CapDP {
 int k,m,L,full;
 Graph g;
 vector<vector<int>> pairings;
 unordered_map<u64,int> pairid;
 vector<int> extremeid;
 map<string,Count> caps;
 vector<uint8_t> scratch;
 vector<vector<u16>> touch;
 vector<u16> mtouch;
 vector<int> delcount;
 int evenmask=0;
 CapDP(int k):k(k),m(4*k),L(m+4),full((1<<m)-1),g(m),touch(1<<m),delcount(1<<m){
    g.states();g.local_patterns(k,true);g.transitions();scratch.resize(size_t(1<<m)*g.S);
    for(int i=0;i<m;i+=2)evenmask|=1<<i;
    for(int i=0;i<=full;i++)delcount[i]=m-__builtin_popcount(unsigned(i));
    Graph small(2*k);small.states();for(const auto&p:small.st)if(p.size()==size_t(2*k)&&all_of(p.begin(),p.end(),[](int x){return x>=0;})){pairid.emplace(small.encode(p),pairings.size());pairings.push_back(p);}
    extremeid.resize(g.S,-1);
    for(int i=2;i<g.S;i++){
       const auto&p=g.st[i];int I=0;for(int a=0;a<m;a++)if(p[a]>=0)I|=1<<a;
       if(I!=evenmask&&I!=(full^evenmask))continue;
       vector<int> q(2*k);for(int a=0;a<2*k;a++){int row=2*a+(I==evenmask?0:1);q[a]=p[row]/2;}
       extremeid[i]=pairid.at(small.encode(q));
    }
    cerr<<"k="<<k<<" Catalan="<<pairings.size()<<"\n";
 }
 void advance(const string&v,int rem,int allowed,Count w,vector<Dict>&next,int spent){
    for(size_t p=0;p<v.size();p+=2){int z=Graph::decode(v,p),a=z>>1,count=(z&1)+1;
       for(auto tr:g.trans[a]){
          int del=full^tr.mask;
          if((del&~allowed)||delcount[tr.mask]>rem)continue;
          size_t h=size_t(tr.mask)*g.S+tr.dest;auto &x=scratch[h];
          if(!x){if(touch[tr.mask].empty())mtouch.push_back(tr.mask);touch[tr.mask].push_back(tr.dest);}
          x=min(2,int(x)+count*tr.count);
       }
    }
    for(auto mask:mtouch){auto&a=touch[mask];bool one=false;size_t base=size_t(mask)*g.S;
       int d=spent+delcount[mask];
       if(d==k){
          assert(delcount[mask]>0);string c(pairings.size(),0);
          for(auto i:a){int val=scratch[base+i];assert(val==1||val==2);one|=(val==1);assert(extremeid[i]>=0);assert(c[extremeid[i]]==0);c[extremeid[i]]=char(val);scratch[base+i]=0;}
          if(one)caps[c]+=w;
       }else{
          sort(a.begin(),a.end());string s;s.reserve(a.size()*2);
          for(auto i:a){int val=scratch[base+i];assert(val==1||val==2);one|=(val==1);Graph::append(s,u16(2*i+val-1));scratch[base+i]=0;}
          if(one)next[d][move(s)]+=w;
       }
       a.clear();
    }
    mtouch.clear();
 }
 bool connected(int p,int q){
    int n=2*k;vector<int> seen(n),todo{0};seen[0]=1;
    for(size_t i=0;i<todo.size();i++)for(int x:{pairings[p][todo[i]],pairings[q][todo[i]]})if(!seen[x])seen[x]=1,todo.push_back(x);
    return todo.size()==size_t(n);
 }
 int reverse(int p){vector<int> q(2*k);for(int i=0;i<2*k;i++)q[2*k-1-i]=2*k-1-pairings[p][i];Graph small(2*k);return pairid.at(small.encode(q));}
 void run(){
    vector<Dict>cur(k);string e;Graph::append(e,2);cur[0][e]=1;
    for(int a=1;a<=k*L;a++){
       vector<Dict>next(k);int allowed=a%2?evenmask:full^evenmask;
       for(int d=0;d<k;d++)for(const auto&[v,w]:cur[d])advance(v,k-d,allowed,w,next,d);
       cur.swap(next);
       Count cw=0;for(auto&[c,w]:caps)cw+=w;
       cerr<<"a="<<a<<" states=";for(auto&di:cur)cerr<<di.size()<<",";cerr<<" captypes="<<caps.size()<<" masks="<<cw<<"\n";
    }
    vector<vector<int>> con(pairings.size(),vector<int>(pairings.size()));vector<int> rev(pairings.size());
    for(size_t i=0;i<pairings.size();i++){rev[i]=reverse(i);for(size_t j=0;j<pairings.size();j++)con[i][j]=connected(i,j);}
    cpp_int even=0,odd=0;for(auto&[p,w]:caps)for(auto&[q,z]:caps){int a=0,b=0;for(size_t i=0;i<p.size();i++)for(size_t j=0;j<q.size();j++){a+=int(p[i])*int(q[j])*con[i][j];b+=int(p[i])*int(q[j])*con[i][rev[j]];}if(a==1)even+=cpp_int(w)*z;if(b==1)odd+=cpp_int(w)*z;}
    cout<<"k="<<k<<" captypes="<<caps.size()<<" even="<<2*even<<" odd="<<2*odd<<"\n";
    for(auto&[c,w]:caps){cout<<"  ";for(char x:c)cout<<int(x);cout<<" "<<w<<"\n";}
 }
};
int main(int argc,char**argv){int k=argc>1?atoi(argv[1]):3;assert(1<=k&&k<=3);CapDP(k).run();}
