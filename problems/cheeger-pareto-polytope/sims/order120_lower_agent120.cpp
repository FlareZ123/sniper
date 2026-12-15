// Agent120: exact order-120 lower certificate. Standard C++17.
// The mathematical reduction is in im-results/order120-h3over2-agent120.md.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <utility>
#include <vector>
using namespace std;
using V=vector<int>;
constexpr int N=16;
int pc(int x){return __builtin_popcount((unsigned)x);}
void require(bool b,const char* why){if(!b)throw runtime_error(why);}

// Every positive entry g has d>=2+ceil(g/2). The number of zero
// neighbors is at most 1 for g=1,2, at most 2 for g=3, else <= z.
int zcap(int g,int z){return min(z,g<=2?1:g==3?2:z);}
bool prefilter(const V& g,int E){
    int p=g.size(),z=N-p,cap=0,need=0;
    for(int x:g){int c=zcap(x,z);cap+=c;need+=max(0,2+(x+1)/2-c);}
    if(cap<2*z || cap+p*(p-1)/2<E || 2*z+(need+1)/2>E)return false;
    // Maximum possible number of zero neighbors with minimum degree:
    // for a star, the k smallest neighbor weights give the strongest
    // necessary inequality g(v)+sum(neighbors)>=2k-floor((k+1)/2).
    int capacity=0;
    for(int i=0;i<p;i++){
        V other;for(int j=0;j<p;j++)if(j!=i)other.push_back(g[j]);
        int mx=-1;
        for(int a=0;a<=zcap(g[i],z);a++)for(int b=0;b<p;b++){
            if(a+b<2+(g[i]+1)/2)continue;
            V w(a,0);w.insert(w.end(),other.end()-b,other.end());
            bool ok=true;int total=g[i];
            for(int k=1;k<=min(3,(int)w.size());k++){
                total+=w[k-1];if(total<2*k-(k+1)/2)ok=false;
            }
            if(ok)mx=max(mx,a);
        }
        if(mx<0)return false;capacity+=mx;
    }
    return capacity>=2*z;
}

// Compress vertices of zero g in one column into counts of their
// positive-neighbor masks; these vertices are independent.
struct PSearch{
    int p,z,E; V g,types,cnt,dc,d,gsum,edgecnt;
    vector<pair<int,int>> pairs; V row;
    long long tested=0,valid=0,profiles=0,survivors=0;
    V active,leaf,deg,ga0,adj,req;
    vector<V> cutmin,cols;
    int m,all;
    PSearch(V gs,int e):p(gs.size()),z(N-p),E(e),g(move(gs)){}
    bool smallcuts(){
        for(int mask=1;mask<(1<<p);mask++){
            int q=pc(mask);if(q>4)continue;
            int e=edgecnt[mask],w=gsum[mask],nmax=min(4-q,z);
            int freq[5]={};
            for(int j=0;j<(int)types.size();j++)if(cnt[j])
                freq[pc(mask&types[j])]+=cnt[j];
            for(int a=0;a<=nmax;a++){
                if(a){int k=4;while(k>=0&&!freq[k])k--;require(k>=0,"zero multiplicities");freq[k]--;e+=k;}
                if(w<2*e-(a+q)/2)return false;
            }
        }
        return true;
    }
    void visitcols(int i,int rem,V& col){
        if(i==m){
            if(rem)return;
            for(int mask=0;mask<=all;mask++){
                int v=0;for(int j=0;j<m;j++)if(mask>>j&1)v+=col[j];
                if(v<req[mask])return;
            }
            cols.push_back(col);return;
        }
        for(int x=ga0[i]%2;x<=min(rem,2*(deg[active[i]]-2)-ga0[i]);x+=2){
            col.push_back(x);visitcols(i+1,rem-x,col);col.pop_back();
        }
    }
    // Among four nonnegative integer captures with sum R, the sum of
    // the q largest is >= q floor(R/4)+min(q,R mod 4).
    static int capture(int R,int q){return q*(R/4)+min(q,R%4);}
    bool componentcuts(const vector<V>& rs){
        for(int a=0;a<=all;a++){
            int r[3]={};for(int j=0;j<m;j++)if(a>>j&1)
                for(int k=0;k<3;k++)r[k]+=rs[k][j];
            int R=r[0]+r[1]+r[2];
            for(int l=0;l<3;l++){
                int j=(l+1)%3,k=(l+2)%3,best[21]={};
                for(int x=0;x<=4;x++)for(int y=0;y<=4;y++){
                    // Columns 0,1 are matchings. Column 2 may be ANY
                    // Q: use only its empty or full vertex set.
                    if((j==2&&x!=0&&x!=4)||(k==2&&y!=0&&y!=4))continue;
                    int u=capture(r[j],x)+capture(r[k],y);
                    for(int t=2*(x+y);t<=20;t++)best[t]=max(best[t],u);
                }
                for(int b=0;b<(int)cutmin[a].size();b++){
                    int n=pc(a)+b,c=cutmin[a][b];
                    if(n<=20&&2*(c+R-2*best[20-n])<3*n)return false;
                    if(n<=12&&2*(c+R-2*r[l]-2*best[12-n])<3*n)return false;
                }
            }
        }
        return true;
    }
    void analyze(){
        adj.assign(N,0);deg.assign(N,0);
        for(int i=0;i<p;i++)adj[i]=row[i];
        int v=p;
        for(int j=0;j<(int)types.size();j++)for(int c=0;c<cnt[j];c++,v++){
            adj[v]=types[j];for(int i=0;i<p;i++)if(types[j]>>i&1)adj[i]|=1<<v;
        }
        require(v==N,"graph order");
        active.clear();leaf.clear();ga0.clear();
        for(int i=0;i<N;i++){
            deg[i]=pc(adj[i]);require(deg[i]>=2,"minimum degree");
            if(deg[i]==2){require(i>=p,"positive degree two");leaf.push_back(i);}
            else{active.push_back(i);ga0.push_back(i<p?g[i]:0);}
        }
        m=active.size();all=(1<<m)-1;
        // Every d=2 vertex has g=0 in ALL columns and zero ports.
        // Such vertices are independent by the first column.
        req.assign(1<<m,0);
        for(int C=1;C<(1<<N);C++)if(pc(C)<=4){
            int aa=0,ee=0;
            for(int j=0;j<m;j++)if(C>>active[j]&1)aa|=1<<j;
            for(int i=0;i<N;i++)if(C>>i&1)ee+=pc(adj[i]&C);
            req[aa]=max(req[aa],ee-pc(C)/2);
        }
        cols.clear();V c;visitcols(0,12,c);
        cutmin.assign(1<<m,{});
        for(int a=0;a<=all;a++){
            int am=0,base=0;
            for(int j=0;j<m;j++)if(a>>j&1)am|=1<<active[j];
            for(int j=0;j<N;j++)if(am>>j&1)base+=deg[j]-pc(adj[j]&am);
            V ds;for(int x:leaf)ds.push_back(2-2*pc(adj[x]&am));
            sort(ds.begin(),ds.end());cutmin[a].push_back(base);
            for(int x:ds){base+=x;cutmin[a].push_back(base);}
        }
        vector<V> rs(3,V(m));
        for(auto& c1:cols)for(auto& c2:cols){
            bool ok=true;
            for(int i=0;i<m;i++){
                int a=ga0[i],b=c1[i],c=c2[i],dd=deg[active[i]]-2;
                rs[0][i]=dd-(b+c)/2;rs[1][i]=dd-(a+c)/2;rs[2][i]=dd-(a+b)/2;
                if(rs[0][i]<0||rs[1][i]<0||rs[2][i]<0||
                   rs[0][i]>4*min(2,a/2)||rs[1][i]>4*min(2,b/2)||rs[2][i]>8){
                    ok=false;break;
                }
            }
            if(!ok)continue;
            for(int j=0;j<3;j++)require(accumulate(rs[j].begin(),rs[j].end(),0)==12,"port sum");
            profiles++;
            if(componentcuts(rs))survivors++;
        }
    }
    void visit(int pos,int rem,int edges){
        if(rem<0||edges<2*rem)return;
        if(!rem){
            if(edges)return;
            for(int i=0;i<p;i++)if(d[i]<2+(g[i]+1)/2)return;
            tested++;if(!smallcuts())return;
            valid++;if(E==28)analyze();return;
        }
        if(pos==(int)types.size())return;
        int mask=types[pos],k=pc(mask),mx=min(rem,edges/k);
        for(int i=0;i<p;i++)if(mask>>i&1)mx=min(mx,zcap(g[i],z)-(d[i]-dc[i]));
        for(int c=0;c<=mx;c++){
            cnt[pos]=c;visit(pos+1,rem-c,edges-c*k);
            for(int i=0;i<p;i++)if(mask>>i&1)d[i]++;
        }
        for(int i=0;i<p;i++)if(mask>>i&1)d[i]-=mx+1;
        cnt[pos]=0;
    }
    void run(){
        for(int i=0;i<p;i++)for(int j=i+1;j<p;j++)pairs.emplace_back(i,j);
        // Every admissible zero vertex has at least two neighbors;
        // all its <=3 chosen neighbors must satisfy the star inequalities.
        for(int mask=1;mask<(1<<p);mask++)if(pc(mask)>=2){
            V w;for(int i=0;i<p;i++)if(mask>>i&1)w.push_back(g[i]);
            sort(w.begin(),w.end());bool ok=true;int total=0;
            for(int j=0;j<min(3,(int)w.size());j++){
                total+=w[j];if(total<2*(j+1)-(j+2)/2)ok=false;
            }
            if(ok)types.push_back(mask);
        }
        sort(types.begin(),types.end(),[](int a,int b){return pc(a)>pc(b)||(pc(a)==pc(b)&&a<b);});
        gsum.assign(1<<p,0);
        for(int a=0;a<(1<<p);a++)for(int i=0;i<p;i++)if(a>>i&1)gsum[a]+=g[i];
        require(pairs.size()<31,"positive core bound");
        for(int cm=0;cm<(1<<(int)pairs.size());cm++){
            int ec=pc(cm);if(ec>E-2*z)continue;
            row.assign(p,0);dc.assign(p,0);edgecnt.assign(1<<p,0);
            for(int t=0;t<(int)pairs.size();t++)if(cm>>t&1){
                auto [a,b]=pairs[t];row[a]|=1<<b;row[b]|=1<<a;dc[a]++;dc[b]++;
            }
            bool ok=true;
            for(int a=1;a<(1<<p);a++)if(pc(a)<=4){
                int ne=0;for(int i=0;i<p;i++)if(a>>i&1)ne+=pc(row[i]&a);
                ne/=2;edgecnt[a]=ne;
                if(gsum[a]<2*ne-pc(a)/2){ok=false;break;}
            }
            if(!ok)continue;
            cnt.assign(types.size(),0);d=dc;visit(0,z,E-ec);
        }
    }
};

void parts(int rem,int lo,V& g,vector<V>& out){
    if(!rem){out.push_back(g);return;}
    if(g.size()==N)return;
    for(int x=lo;x<=rem;x++){g.push_back(x);parts(rem-x,x,g,out);g.pop_back();}
}

struct HSearch{
    vector<pair<int,int>> pairs,cuts;array<int,8>d{},adj{};
    long long tested=0,pass=0;
    void rec(int i,int rem){
        if(!rem){
            tested++;
            for(int v=0;v<8;v++)if(d[v]<2)return;
            for(int a=0;a<8;a++)if(d[a]==2)for(int b=a+1;b<8;b++)
                if(d[b]==2&&(adj[a]>>b&1))return;
            for(auto [m,k]:cuts){
                int c=0;for(int a=0;a<8;a++)if(m>>a&1)c+=d[a]-pc(adj[a]&m);
                if(c<k)return;
            }
            pass++;
            // All surviving labeled graphs must be literally K_(2,6).
            int roots=0;for(int v=0;v<8;v++)if(d[v]==6)roots|=1<<v;
            require(pc(roots)==2,"hub roots");
            for(int v=0;v<8;v++)require(adj[v]==((roots>>v&1)?(255^roots):roots),"hub not K2,6");
            return;
        }
        if((int)pairs.size()-i<rem)return;
        auto [a,b]=pairs[i];
        d[a]++;d[b]++;adj[a]|=1<<b;adj[b]|=1<<a;rec(i+1,rem-1);
        d[a]--;d[b]--;adj[a]^=1<<b;adj[b]^=1<<a;rec(i+1,rem);
    }
    void run(){
        for(int i=0;i<8;i++)for(int j=i+1;j<8;j++)pairs.emplace_back(i,j);
        for(int k=3;k<=4;k++)for(int m=0;m<256;m++)
            if(pc(m)==k&&(k!=4||m<128))cuts.push_back({m,(3*k+1)/2});
        rec(0,12);
        require(tested==30421755&&pass==28,"hub census");
        cout<<"H12: labeled graphs="<<tested<<" survivors="<<pass<<", all K2,6\n";
    }
};
int main(){
    for(int E=22;E<=28;E++){
        vector<V> pp;V g;parts(2*E-44,1,g,pp);
        long long candidates=0,tested=0,valid=0,profiles=0,survivors=0;
        for(auto& q:pp)if(prefilter(q,E)){
            candidates++;PSearch a(q,E);a.run();
            tested+=a.tested;valid+=a.valid;profiles+=a.profiles;survivors+=a.survivors;
        }
        cout<<"P"<<E<<": partitions="<<pp.size()<<" prefilter="<<candidates
            <<" tested="<<tested<<" valid="<<valid<<" profiles="<<profiles
            <<" two-matching survivors="<<survivors<<"\n";
        if(E<28)require(valid==0,"P below 28");
        else require(candidates==17&&tested==114820&&valid==726&&profiles==226&&survivors==0,"P28 census or exclusion");
    }
    HSearch().run();
    cout<<"PASS: P>=28; P28 cannot meet two matching Qs; H>=12 and H12=K2,6\n";
}
