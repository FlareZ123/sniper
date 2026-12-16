// Exact bounded templates for an all-length maximal-cycle core theorem.
// C++17, no external libraries. Run without NDEBUG.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using U=uint32_t;
U bit(int i){return U(1)<<i;}
U full(int n){return bit(n)-1;}
int pc(U x){return __builtin_popcount(x);}
int low(U x){return __builtin_ctz(x);}
U rot(U x,int r,int n){return ((x<<r)|(x>>(n-r)))&full(n);}
struct Forest { U kept; vector<U> parts; };
vector<Forest> forests(int n,int r,U blocked){
    vector<Forest> out;
    for(U d=0;d<=full(n);++d){
        if(pc(d)!=r || (d&rot(d,1,n)&rot(blocked,1,n))) continue;
        U s=full(n)^d,w=s; vector<U> c;
        while(w){ U a=w&-w,q=a; while(q){int v=low(q);q&=q-1;
            U t=(bit((v+1)%n)|bit((v+n-1)%n))&w&~a; a|=t;q|=t;}
            w^=a;c.push_back(a); }
        out.push_back({s,c});
    } return out;
}
struct DSU { array<int,20> p{}; DSU(){iota(p.begin(),p.end(),0);}
    int get(int x){return p[x]==x?x:p[x]=get(p[x]);}
    void join(int x,int y){p[get(x)]=get(y);} };
// Independent literal verification of each positive forest-contraction test.
void checkLiteral(int n,U kept,const vector<U>& A,const vector<int>& E){
    int r=A.size(),m=n+r; vector<U> g(m); auto add=[&](int a,int b){g[a]|=bit(b);g[b]|=bit(a);};
    for(int i=0;i<n;++i)add(i,(i+1)%n);
    for(int i=0;i<r;++i)for(int j=0;j<n;++j)if(A[i]&bit(j))add(n+i,j);
    int h=0;for(int i=0;i<r;++i)for(int j=0;j<i;++j)if(E[h++])add(n+i,n+j);
    U w=kept|(full(r)<<n);assert(pc(w)==n);int deg=0;
    for(U s=w;s;s&=s-1)deg+=pc(g[low(s)]&w);assert(deg==2*(n-1));
    U a=w&-w,q=a;while(q){int v=low(q);q&=q-1;U t=g[v]&w&~a;a|=t;q|=t;}assert(a==w);
}
bool forbidden(int n,const vector<Forest>& F,const vector<U>& A,const vector<int>& E){
    int r=A.size(),e0=accumulate(E.begin(),E.end(),0);assert((int)E.size()==r*(r-1)/2);
    for(auto &f:F){int k=f.parts.size(),e=e0;for(U a:A)e+=pc(a&f.kept);
        if(e!=k+r-1)continue; DSU ds;
        for(int i=0;i<r;++i)for(int j=0;j<k;++j)if(A[i]&f.parts[j])ds.join(k+i,j);
        int h=0;for(int i=0;i<r;++i)for(int j=0;j<i;++j)if(E[h++])ds.join(k+i,k+j);
        bool conn=true;for(int i=1;i<k+r;++i)if(ds.get(i)!=ds.get(0)){conn=false;break;}
        if(conn){checkLiteral(n,f.kept,A,E);return true;}
    }return false;
}
vector<U> witnesses(int n,U blocked){
    vector<U> s;for(int i=0;i<n;++i)if(!(blocked&bit(i)))for(int j=0;j<n;++j)
        if(j!=i&&j!=(i+1)%n&&j!=(i+n-1)%n&&j!=(i+2)%n)s.push_back(bit(i)|bit((i+1)%n)|bit(j));
    sort(s.begin(),s.end()); assert(adjacent_find(s.begin(),s.end())==s.end());return s;
}
int geometric(U p,U q,int n){
    int a=-1;for(int i=0;i<n;++i)if((p&bit(i))&&(p&bit((i+1)%n))){assert(a==-1);a=i;}assert(a>=0);
    int b=(a+1)%n,c=low(p^bit(a)^bit(b));U L=bit(c),R=bit(a);
    for(int t=b;t!=c;t=(t+1)%n)L|=bit(t);
    for(int t=c;t!=a;t=(t+1)%n)R|=bit(t);
    return !!(q&~L)&&!!(q&~R);
}
// All writes to known are justified by a literal forbidden n-tree under the
// opposite bit. Geometric is only the proposed bit, not an assumed edge.
int solve(int n,U blocked,const set<pair<U,U>>& targets){
    auto s=witnesses(n,blocked);int m=s.size();auto F2=forests(n,2,blocked),F3=forests(n,3,blocked),F4=forests(n,4,blocked);
    vector<vector<int>> known(m,vector<int>(m,-1)),g(m,vector<int>(m));
    vector<pair<int,int>> Q;for(auto [p,q]:targets){int i=lower_bound(s.begin(),s.end(),p)-s.begin(),j=lower_bound(s.begin(),s.end(),q)-s.begin();assert(i<m&&j<m&&s[i]==p&&s[j]==q);Q.emplace_back(i,j);}
    auto setbit=[&](int i,int j){assert(known[i][j]==-1);known[i][j]=known[j][i]=g[i][j];};
    for(int i=0;i<m;++i)for(int j=0;j<i;++j){g[i][j]=g[j][i]=geometric(s[i],s[j],n);assert(g[i][j]==geometric(s[j],s[i],n));if(forbidden(n,F2,{s[i],s[j]},{1-g[i][j]}))setbit(i,j);}
    int four=0;
    for(;;){int pending=0;for(auto [i,j]:Q)pending+=known[i][j]<0;if(!pending)return four;
        int added=0;
        for(int i=0;i<m;++i)for(int j=0;j<i;++j)for(int k=0;k<j;++k){
            int a=known[i][j],b=known[i][k],c=known[j][k];if((a<0)+(b<0)+(c<0)!=1)continue;
            if(a<0)a=1-g[i][j];else if(b<0)b=1-g[i][k];else c=1-g[j][k];
            if(forbidden(n,F3,{s[i],s[j],s[k]},{a,b,c})){
                if(known[i][j]<0)setbit(i,j);else if(known[i][k]<0)setbit(i,k);else setbit(j,k);++added;}
        }
        if(added)continue;
        for(auto [i,j]:Q)if(known[i][j]<0){bool found=false;
            for(int k=0;k<m&&!found;++k)if(k!=i&&k!=j&&known[i][k]>=0&&known[j][k]>=0)
                for(int h=0;h<k&&!found;++h)if(h!=i&&h!=j&&known[i][h]>=0&&known[j][h]>=0&&known[k][h]>=0)
                    if(forbidden(n,F4,{s[i],s[j],s[k],s[h]},{1-g[i][j],known[i][k],known[j][k],known[i][h],known[j][h],known[k][h]})){
                        setbit(i,j);found=true;++added;++four;}
        }
        assert(added>0);
    }
}
int main(){int total=0,groups=0,steps4=0;
    for(int n=5;n<=14;++n){auto s=witnesses(n,0);map<U,set<pair<U,U>>> cases;
        for(int j=3;j<=n-2;++j){U p=3|bit(j);for(U q:s)if(p!=q){
            U marks=p|q,B=0;bool ok=true;
            for(int a=0;a<n;++a)if(marks&bit(a)){int d=1;while(!(marks&bit((a+d)%n)))++d;
                if(d>3){ok=false;break;}if(d==3)B|=bit((a+1)%n);}
            if(!ok)continue;
            int r=0;for(int k=1;k<n;++k)if(rot(B,k,n)<rot(B,r,n))r=k;
            U pp=rot(p,r,n),qq=rot(q,r,n);if(pp>qq)swap(pp,qq);cases[rot(B,r,n)].insert({pp,qq});
        }}
        int cnt=0,four=0;for(auto &[B,T]:cases){cnt+=T.size();four+=solve(n,B,T);}
        cout<<"length="<<n<<" groups="<<cases.size()<<" targets="<<cnt<<" four_witness="<<four<<'\n';
        total+=cnt;groups+=cases.size();steps4+=four;
    }assert(total==353&&groups==39);cout<<"PASS groups="<<groups<<" targets="<<total<<" four_witness="<<steps4<<'\n';
}
