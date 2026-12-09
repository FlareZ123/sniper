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

// fix p arbitrary triple; all core-core pairs known by the geometric theorem.
// Deductions about z-core adjacencies by forbidden trees.
struct Counts{int n=0,r2=0,r3=0,un=0;};
Counts solveRow(int n,U B,U p,const set<U>&targets){
 auto s=witnesses(n,B);int m=s.size();auto F2=forests(n,2,B),F3=forests(n,3,B);vector<int>g(m),known(m,-1);vector<vector<int>> E(m,vector<int>(m));
 Counts cnt;
 for(int i=0;i<m;i++){
   g[i]=geometric(s[i],p,n);if(forbidden(n,F2,{p,s[i]},{1-g[i]})){known[i]=g[i];cnt.r2++;}
   for(int j=0;j<i;j++)E[i][j]=E[j][i]=geometric(s[i],s[j],n);
 }
 int pending;
 do{
 pending=0;for(U q:targets){auto i=lower_bound(s.begin(),s.end(),q)-s.begin();assert(i<m&&s[i]==q);pending+=(known[i]<0);}if(!pending)break;
 int added=0;
 for(int i=0;i<m;i++)if(known[i]<0){for(int j=0;j<m;j++)if(known[j]>=0&&forbidden(n,F3,{p,s[i],s[j]},{1-g[i],known[j],E[i][j]})){known[i]=g[i];added++;cnt.r3++;break;}}
 if(added)continue;

 if(!added)break;
 }while(1);
 for(U q:targets){int i=lower_bound(s.begin(),s.end(),q)-s.begin();cnt.un+=known[i]<0;cnt.n++;}
 if(cnt.un){for(U q:targets){int i=lower_bound(s.begin(),s.end(),q)-s.begin();if(known[i]<0){cout<<"unresolved "<<n<<" "<<B<<" "<<p<<" "<<q<<" proposed="<<g[i]<<"\n";break;}}}
 return cnt;
}
int main(int argc,char**argv){int maxn=16,min=5,groups=0,targets=0;
 for(int n=min;n<=maxn;n++){map<pair<U,U>,set<U>> cases;auto s=witnesses(n,0);for(int a=1;a<n-1;a++)for(int b=a+1;b<n;b++){
 U p=1|bit(a)|bit(b);if(p>rot(p,n-a,n)||p>rot(p,n-b,n))continue; // canonical arbitrary triple, rotation
 for(U q:s){U marks=p|q,B=0;bool ok=true;for(int k=0;k<n;k++)if(marks&bit(k)){int d=1;while(!(marks&bit((k+d)%n)))d++;if(d>3){ok=false;break;}if(d==3)B|=bit((k+1)%n);}if(!ok)continue;
 // canonical rotation of combined blocked mask and p
 int rr=0;for(int k=1;k<n;k++)if(make_pair(rot(B,k,n),rot(p,k,n))<make_pair(rot(B,rr,n),rot(p,rr,n)))rr=k;
 cases[{rot(B,rr,n),rot(p,rr,n)}].insert(rot(q,rr,n));
 }}
 Counts tot;for(auto &[bp,Q]:cases){auto c=solveRow(n,bp.first,bp.second,Q);tot.n+=c.n;tot.r2+=c.r2;tot.r3+=c.r3;tot.un+=c.un;}
 cout<<"n="<<n<<" cases="<<cases.size()<<" targets="<<tot.n<<" r2="<<tot.r2<<" r3="<<tot.r3<<" unresolved="<<tot.un<<endl;assert(tot.un==0);groups+=cases.size();targets+=tot.n;
 }
 assert(groups==657&&targets==1497);cout<<"PASS groups="<<groups<<" targets="<<targets<<endl;
}
