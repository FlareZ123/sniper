// Search only coefficient-zero size profiles; all others are settled
// analytically by the exact transfer coefficient in A62's proof.
// Enumerate integer list sets in consecutive ranges, without implying
// that finite absence proves the all-integer conjecture.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
#include <algorithm>
using namespace std;
using U=uint64_t;
struct M{long long a,b,c,d;};
M mul(M x,M y){return{x.a*y.a+x.b*y.c,x.a*y.b+x.b*y.d,x.c*y.a+x.d*y.c,x.c*y.b+x.d*y.d};}
M mat(int d){return{d,-1,d*(d-1),-d};}
int pc(int x){return __builtin_popcount((unsigned)x);}
int pc64(U x){return __builtin_popcountll(x);}
vector<int> elems(int m,int k){vector<int>r;for(int i=0;i<k;i++)if(m&(1<<i))r.push_back(i);return r;}
U image(const vector<int>&lists,int q){
    int n=lists.size(); U out=0;
    for(int x=0;x<q;x++)if(lists[0]&(1<<x)){
        vector<U> f(q),g(q);f[x]=U(1)<<x;
        for(int i=1;i<n;i++){
            fill(g.begin(),g.end(),0);
            for(int y=0;y<q;y++)if(lists[i]&(1<<y)){
                U s=0;for(int z=0;z<q;z++)if(z!=y)s|=f[z];
                g[y]=s<<y;
            }
            f.swap(g);
        }
        for(int y=0;y<q;y++)if(y!=x)out|=f[y];
    }
    return out;
}
bool canonical(const vector<int>&d){
    int n=d.size();
    for(int r=0;r<n;r++){
        vector<int>x(n),y(n);
        for(int i=0;i<n;i++){x[i]=d[(i+r)%n];y[i]=d[(r-i+n)%n];}
        if(x<d||y<d)return false;
    }
    return true;
}
void printvec(const vector<int>&d){for(auto x:d)cout<<" "<<x;}
struct Search{
    int n,q;
    vector<vector<int>> masks;
    vector<int>d,ls;
    uint64_t profiles=0,cases=0,witnesses=0;
    int leastGap=100000;
    Search(int n,int q):n(n),q(q),masks(q+1),d(n),ls(n){
        assert(n*(q-1)<64);
        for(int m=1;m<(1<<q);m++)if(pc(m)>=2)masks[pc(m)].push_back(m);
    }
    void lists(int i,int want){
        if(i==n){
            cases++;
            int got=pc64(image(ls,q));
            leastGap=min(leastGap,got-want);
            if(got<want){
                witnesses++;
                if(witnesses<=10){cout<<"WITNESS n="<<n<<" q="<<q<<" want="<<want<<" got="<<got<<" masks";printvec(ls);cout<<"\n";}
            }
            return;
        }
        for(int m:masks[d[i]+1]){ls[i]=m;lists(i+1,want);}
    }
    void degrees(int i,M prod,int sum){
        if(i==n){
            if(prod.a+prod.d||!canonical(d))return;
            profiles++;
            uint64_t before=cases;
            lists(0,sum-n+1);
            cout<<"PROFILE n="<<n<<" q="<<q<<" d";printvec(d);
            cout<<" cases="<<cases-before<<" witnesses_total="<<witnesses<<" min_gap="<<leastGap<<"\n";
            return;
        }
        for(int k=1;k<q;k++){d[i]=k;degrees(i+1,mul(prod,mat(k)),sum+k);}
    }
    void run(){
        degrees(0,{1,0,0,1},0);
        cout<<"TOTAL n="<<n<<" q="<<q<<" profiles="<<profiles<<" cases="<<cases
            <<" witnesses="<<witnesses<<" leastGap="<<leastGap<<"\n";
    }
};
int main(){
    Search(4,8).run();
    Search(6,5).run();
    Search(8,4).run();
    Search(10,3).run();
}
