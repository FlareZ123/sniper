// Q12 candidate proof: exact shifted-link and joint-witness certificate.
// Based on Agent 23 shift-link-agent23.cpp, blob 78cf4242b57028e8052473e501537220a39abc79.
// Build: g++ -O3 -std=c++17 q12_witness_refinement.cpp -o q12check
// Run: ./q12check   (keep assertions enabled)
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <functional>
#include <vector>
using namespace std;
using I=int64_t;
constexpr int MAXN=16,INF=100000000;
using Face=array<int,MAXN+1>;
int n=12,m=11,N=4096,d=2047,t,H,linkH,cap[MAXN+1],C[MAXN+1][MAXN+1];
int bin(int a,int b){return a>=0 && a<=MAXN && b>=0 && b<=a?C[a][b]:0;}
int kk(int i,int q,int j){if(!q)return 0;if(!j)return q;if(j>i)return 0;if(j==i)return 1;int a=n;while(bin(a,i)>q)--a;return bin(a,i-j)+kk(i-1,q-bin(a,i),j);}
vector<int> lo[MAXN+1],up[MAXN+1][MAXN+1];
int hi(int i,int a,int dim){return min((dim-i+1)*a/i,int(upper_bound(lo[i].begin(),lo[i].end(),a)-lo[i].begin())-1);}
void edge_bounds(){vector<int>E={0,0},F={-1,0};for(int k=1;k<=n;k++){int half=1<<(k-1);vector<int>G(2*half+1),J(2*half+1,-1);for(int s=1;s<=2*half;s++)G[s]=G[s-1]+__builtin_popcount(s-1);for(int a=0;a<=half;a++)for(int b=0;b<=a;b++)assert(E[a]+E[b]+b<=G[a+b]);for(int v=1;v<=half;v++)if(F[v]>=0)for(int u=1;u<=v;u++)J[v+u]=max(J[v+u],min(G[v+u],F[v]+E[u]+u));E.swap(G);F.swap(J);}int small=0;for(int s=0;s<=N/2;s++)if(n*s-2*E[s]<=d)small=s;assert(3*small<N);t=0;for(int s=0;s<=small;s++)if(F[s]>=0&&n*s-2*F[s]<=d)t=s;H=0;while((1<<(H+1))<=t)++H;cout<<"n="<<n<<" small="<<small<<" t="<<t<<" H="<<H<<"\n";}
using Mat=vector<vector<int>>;Mat tail[MAXN+2];
int layercap[MAXN+1];
void capacities(){tail[H+1]=Mat(bin(n,H)+1,vector<int>(t+1,0));for(int i=H;i>=2;i--){int A=bin(n,i-1),B=bin(n,i);tail[i]=Mat(A+1,vector<int>(t+1,INF));vector<int>pref(B+1,INF);for(int q=0;q<=t;q++){int best=INF;for(int b=0;b<=min(B,q);b++){best=min(best,(n-2*i)*b+tail[i+1][b][q-b]);pref[b]=best;}for(int a=0;a<=A;a++)tail[i][a][q]=pref[min(q,hi(i,a,n))];}}
Mat pre(bin(n,1)+1,vector<int>(t+1,INF));pre[n][n+1]=n+n*(n-2);cap[0]=1;cap[1]=n+1;layercap[0]=1;layercap[1]=n;
for(int i=2;i<=H;i++){int A=bin(n,i-1),B=bin(n,i);for(int q=0;q<=t;q++)for(int a=A-1;a>=0;a--)pre[a][q]=min(pre[a][q],pre[a+1][q]);Mat nex(B+1,vector<int>(t+1,INF));for(int b=0;b<=B;b++){int a=max(lo[i][b],(i*b+n-i)/(n-i+1));if(a>A)continue;for(int q=b;q<=t;q++)if(pre[a][q-b]<INF){int val=pre[a][q-b]+(n-2*i)*b;nex[b][q]=val;if(val+tail[i+1][b][t-q]<=d){cap[i]=max(cap[i],q);layercap[i]=max(layercap[i],b);}}}pre.swap(nex);}
for(int i=H+1;i<=n;i++){cap[i]=cap[H];}
cout<<"cap:";for(int i=0;i<=n;i++)cout<<' '<<cap[i];cout<<"\nlayercap:";for(int i=0;i<=n;i++)cout<<' '<<layercap[i];cout<<"\n";}
I scale=1,M[MAXN+1];
void constants(){for(int j=2;j<=n-1;j++)scale*=j/2+1;for(int j=1;j<n;j+=2)if(j+1<n){int a=bin(n,j)/(j+1),b=bin(n,j+1)/(j+2);for(int x=0;x<=a;x++){int y=(bin(n,j+1)-kk(n-j,(j+1)*x,1))/(j+2);assert(x*b+y*a<=a*b);}}for(int j=1;j<n;j++){I cur=scale,tot=scale;for(int k=j;k<n;k++){if(k>j){assert(cur*(n-k)%(k/2+1)==0);cur=cur*(n-k)/(k/2+1);tot+=cur;}M[k]=max(M[k],I(bin(n,j)/(j+1))*tot);}}}
Face L(const Face&f,int k){Face out{};for(int z=0;z<=n;z++){int a=z-k-1,b=z-1-k;if(z<=m)out[z]+=a<=0?bin(m,z):up[k+1][a][f[a]];if(z>=1)out[z]+=b<=0?bin(m,z-1):up[k][b][f[b]];}return out;}
// If F has exactly a=f[1] active coordinates, every j-face lies
// in that a-cube. Partition its upper shadow by inactive coordinates.
int active_A(const Face&f,int k,int z){
    if(z<0||z>m)return 0;
    if(z<=k)return bin(m,z);
    int a=f[1],j=z-k,q=f[j];if(!q)return 0;
    int value=0;
    for(int s=0;s<=min(k,m-a);s++){
        int target=z-s;
        if(target>a)continue;
        value+=bin(m-a,s)*kk(a-j,q,target-j);
    }
    return value;
}
Face active_L(const Face&f,int k){Face out{};for(int z=0;z<=n;z++)out[z]=active_A(f,k+1,z)+active_A(f,k,z-1);return out;}
int excess(const Face&l){int a=0,res=0;for(int z=0;z<=n;z++){a+=l[z];res=max(res,a-cap[z]);}return res;}
// New: if B contains the mandatory profile, each of its layers is at least
// that large. Propagate shadow lower bounds downwards. Independently cap
// each layer by the largest layer count in any cheap relaxed witness.
// A stronger excess lower bound sums unavoidable layer deficits, including
// any prefix followed by individual layer deficits.
int new_excess(const Face& l){int ans=0,p=0,extra=0;for(int z=0;z<=n;z++)extra+=max(0,l[z]-layercap[z]);ans=extra;for(int z=0;z<=n;z++){p+=l[z];extra-=max(0,l[z]-layercap[z]);ans=max(ans,p-cap[z]+extra);} // rank support outside target layers does not apply because N contains T
return ans;}
// Given mandatory profile, take exact minimum cut over the relaxation
// with all constraints below split i, and unconstrained precomputed tail.
// First use inexpensive necessary tests; then optionally recursive search.
bool feasible(Face need){
for(int i=H;i>=2;i--)need[i-1]=max(need[i-1],lo[i][need[i]]);
int size=0,cost=0;for(int i=0;i<=n;i++){if(need[i]>layercap[i])return false;size+=need[i];cost+=(n-2*i)*need[i];}
if(size>t)return false;
// Fill remaining size into highest negative-cost grades up to global layer caps.
for(int i=H;i>n/2;i--){int x=min(t-size,layercap[i]-need[i]);size+=x;cost+=(n-2*i)*x;}
return cost<=d;
}
I nodes=0;
bool dfs_feasible(const Face& need,const Face& suff,int i,int prev,int size,int cost){
    ++nodes;
    if(i>H)return cost<=d;
    int upper=min({hi(i,prev,n),layercap[i],t-size-suff[i+1]});
    // Any actual witness count satisfies these bounds, so this enumerates
    // exactly the relaxed extensions. An unconstrained tail is a lower bound.
    for(int b=need[i];b<=upper;b++){
        int c=cost+(n-2*i)*b,q=size+b;
        if(c+tail[i+1][b][t-q]>d)continue;
        if(dfs_feasible(need,suff,i+1,b,q,c))return true;
    }
    return false;
}
bool exact_feasible(Face need){
    for(int i=H;i>=2;i--)need[i-1]=max(need[i-1],lo[i][need[i]]);
    Face suff{};for(int i=H;i>=2;i--)suff[i]=suff[i+1]+need[i];
    return dfs_feasible(need,suff,2,n,n+1,n+n*(n-2));
}
I jointnodes=0;
Face selected{},lastWitness{},coordNeed{};
using SplitLayers=array<array<Face,MAXN>,MAXN>;
const SplitLayers* splitLayers=nullptr;
int split_hi(int i,int prev){
    int z=prev-coordNeed[i-1];if(z<0)return -1;
    z=min(z,bin(n-1,i-1));
    return z+hi(i,z,n-1);
}
struct RadiusTest {Face l; int limit;};
// Relax the remaining adjacent-level constraints to per-layer upper bounds.
// Minimize cut by selecting required overlap cells cheapest first, then
// fill spare capacity with negative-cost cells. Exchange proves optimality
// over this relaxed set of independent cell counts.
bool optimistic(const Face& need,const Face& upper,const RadiusTest& R,int i,int size,int cost,int deficit){
    int room=t-size,required=0,base=0;
    Face overlap{},rest{};
    for(int j=i;j<=H;j++){
        int a=need[j],b=upper[j];if(a>b)return false;
        room-=a;cost+=(n-2*j)*a;
        base+=max(0,R.l[j]-a);
        overlap[j]=max(0,min(b,R.l[j])-a);
        rest[j]=b-a-overlap[j];
    }
    if(room<0)return false;
    required=max(0,deficit+base-R.limit);
    if(required>room)return false;
    for(int j=H;j>=i;j--){int v=min(required,overlap[j]);required-=v;overlap[j]-=v;room-=v;cost+=(n-2*j)*v;}
    if(required)return false;
    for(int j=H;j>=i&&j>n/2;j--){int v=min(room,overlap[j]+rest[j]);room-=v;cost+=(n-2*j)*v;}
    return cost<=d;
}
bool dfs_joint(const Face& need,const Face& suff,const vector<RadiusTest>& tests,Face deficits,int i,int prev,int size,int cost){
    ++jointnodes;
    if(i>H){if(cost<=d){lastWitness=selected;return true;}return false;}
    Face upper{};int a=prev;
    for(int j=i;j<=H;j++){a=min({hi(j,a,n),split_hi(j,a),layercap[j],t-size-suff[j+1]});if(a<need[j])return false;upper[j]=a;}
    for(size_t j=0;j<tests.size();j++)if(!optimistic(need,upper,tests[j],i,size,cost,deficits[j]))return false;
    for(int b=need[i];b<=upper[i];b++){
        int c=cost+(n-2*i)*b,q=size+b;
        if(c+tail[i+1][b][t-q]>d)continue;
        auto ds=deficits;bool ok=true;
        for(size_t j=0;j<tests.size();j++){
            int delta=max(0,tests[j].l[i]-b);
            if(splitLayers)for(int c0=0;c0<n;c0++)delta=max(delta,(*splitLayers)[j+1][c0][i]-prev+(*splitLayers)[0][c0][i-1]);
            ds[j]+=delta;
            if(ds[j]>tests[j].limit){ok=false;break;}
        }
        selected[i]=b;
        if(ok && dfs_joint(need,suff,tests,ds,i+1,b,q,c))return true;
    }
    return false;
}
bool joint_feasible(Face need,const Face& f,int r,bool active=false,const vector<Face>* exact=nullptr,bool rounding=false,const Face* coord=nullptr,const SplitLayers* layers=nullptr,bool star_edge=false){
    for(int i=H;i>=2;i--)need[i-1]=max(need[i-1],lo[i][need[i]]);
    Face suff{};for(int i=H;i>=2;i--)suff[i]=suff[i+1]+need[i];
    vector<RadiusTest>tests;Face deficits{};
    for(int k=1;k<n;k++){
        if(M[k]*r>I(N)*scale)break;
        Face l=exact?(*exact)[k]:(active?active_L(f,k):L(f,k));int delta=0;
        for(int i=H+1;i<=n;i++)delta+=l[i];
        int limit=int((M[k]*r-1)/scale);
        if(rounding && k==2)limit=min(limit,36*r-3);
        if(star_edge && k==1)limit=min(limit,4*r-1);
        if(delta>limit)return false;
        deficits[tests.size()]=delta;tests.push_back({l,limit});
    }
    coordNeed=coord?*coord:Face{};splitLayers=layers;selected={};selected[0]=1;selected[1]=n;return dfs_joint(need,suff,tests,deficits,2,n,n+1,n+n*(n-2));
}
// Enumerate genuine shifted downsets in the remaining f-vector profiles.
// Reverse the coordinate order so shiftedness is toward smaller indices.
I shapeCount=0,shapeSurvive=0,shapeNodes=0,roundSurvive=0,splitSurvive=0,overlapSurvive=0,edgeSurvive=0;
vector<Face> exact_layers(const vector<unsigned char>& member,Face& coord,SplitLayers& plus){
    const int sz=1<<m;
    vector<int> h(sz,-100);
    for(int x=0;x<sz;x++)if(member[x])h[x]=__builtin_popcount((unsigned)x);
    for(int j=0;j<m;j++)for(int x=0;x<sz;x++)if(x&(1<<j))h[x]=max(h[x],h[x^(1<<j)]);
    vector<Face> out(n);
    Face per[MAXN]{};
    for(int x=0;x<sz;x++){
        int z=__builtin_popcount((unsigned)x),dist=z-h[x];
        if(dist<=1)for(int j=0;j<m;j++)if(x&(1<<j))++per[j][z];
        if(dist==0){++per[m][z+1];for(int j=0;j<m;j++)if(x&(1<<j))++per[j][z+1];}
        for(int k=0;k<n;k++){
            if(dist<=k+1){++out[k][z];for(int c0=0;c0<m;c0++)if(x&(1<<c0))++plus[k][c0][z];}
            if(dist<=k){++out[k][z+1];++plus[k][m][z+1];for(int c0=0;c0<m;c0++)if(x&(1<<c0))++plus[k][c0][z+1];}
        }
    }
    for(int j=0;j<n;j++)for(int i=0;i<=n;i++)coord[i]=max(coord[i],per[j][i]);
    return out;
}
bool shapes(const Face& f,int r){
    int a=f[1],maxgrade=1;while(maxgrade+1<=linkH&&f[maxgrade+1])++maxgrade;
    vector<unsigned char> member(1<<m,0);member[0]=1;for(int j=0;j<a;j++)member[1<<j]=1;
    bool any=false;
    function<void(int)> grade=[&](int k){
        if(k>maxgrade){
            ++shapeCount;Face coord{};SplitLayers plus{};auto ex=exact_layers(member,coord,plus);
            if(feasible(ex[0])&&joint_feasible(ex[0],f,r,false,&ex)){
                ++shapeSurvive;
                cout<<"survivor rank="<<r<<" faces:";for(int x=0;x<(1<<m);x++)if(member[x]&&__builtin_popcount((unsigned)x)>=2)cout<<' '<<x;cout<<" witness:";for(int j=0;j<=H;j++)cout<<' '<<lastWitness[j];cout<<"\n";
                cout<<"radius layer sums:";for(int k=0;k<4;k++){int sum=0,def=0;for(int j=0;j<=n;j++){sum+=ex[k][j];def+=max(0,ex[k][j]-lastWitness[j]);}cout<<" k="<<k<<" size="<<sum<<" def="<<def<<" limit="<<M[k]*r/scale;}cout<<"\n";
                if(joint_feasible(ex[0],f,r,false,&ex,true)){++roundSurvive;cout<<"rounding residual witness:";for(int j=0;j<=H;j++)cout<<' '<<lastWitness[j];cout<<"\n";if(joint_feasible(ex[0],f,r,false,&ex,true,&coord)){++splitSurvive;cout<<"split residual witness:";for(int j=0;j<=H;j++)cout<<' '<<lastWitness[j];cout<<"\n";if(joint_feasible(ex[0],f,r,false,&ex,true,&coord,&plus)){++overlapSurvive;cout<<"OVERLAP RESIDUAL witness:";for(int j=0;j<=H;j++)cout<<' '<<lastWitness[j];cout<<"\n";
                    // The sole remaining shape is full-star: all 11 singles
                    // and all 10 edges incident to one center, no higher faces.
                    // Every exterior neighbor of its minimal support has exactly 3 support neighbors.
                    bool star=(f[1]==m&&f[2]==m-1&&f[3]==0);
                    int maxdeg=0;for(int c0=0;c0<m;c0++){int deg=0;for(int j=0;j<m;j++)if(j!=c0&&member[(1<<j)|(1<<c0)])++deg;maxdeg=max(maxdeg,deg);}
                    star=star&&maxdeg==m-1;
                    if(!star){++edgeSurvive;any=true;}
                    else {
                        // For the full star T, N1[T] has all grades <=3 and
                        // the 165 four-faces containing its center. If a and b
                        // count noncenter triples and center four-faces in B,
                        // b<=a, and weighted q<r forces a+b>=330-(4r-1).
                        // Minimum cut from grades 0..4, less the maximum
                        // negative contribution of grades 7..9, exceeds d.
                        assert(r==22 && n==12);
                        int cut_lb=990+5*(330-(4*r-1))
                            -2*layercap[7]-4*layercap[8]-6*layercap[9];
                        assert(cut_lb>d);
                        // Independent exact joint-search corroboration.
                        assert(!joint_feasible(ex[0],f,r,false,&ex,true,&coord,&plus,true));
                        cout<<"full-star analytic cut lower bound="<<cut_lb<<" > "<<d<<"\n";
                    }
                }}}
            }
            return;
        }
        vector<int> cand;
        for(int x=1;x<(1<<a);x++)if(__builtin_popcount((unsigned)x)==k){
            bool ok=true;for(int z=x;z;z&=z-1){int bit=z&-z;if(!member[x^bit]){ok=false;break;}}
            if(ok)cand.push_back(x);
        }
        function<void(int,int)> choose=[&](int i,int left){
            ++shapeNodes;
            if(left==0){grade(k+1);return;}
            if(int(cand.size())-i<left)return;
            int x=cand[i];bool ok=true;
            for(int j=0;j<a&&ok;j++)if(x&(1<<j))for(int b=0;b<j;b++)if(!(x&(1<<b))&&!member[x^(1<<j)^(1<<b)]){ok=false;break;}
            if(ok){member[x]=1;choose(i+1,left-1);member[x]=0;}
            choose(i+1,left);
        };
        choose(0,f[k]);
    };
    grade(2);return any;
}
I profiles=0,fit=0,oldfail=0,layerfail=0,newfail=0,exactfail=0,jointfail=0,activefail=0,shapefail=0,rankhist[1000]{};
void check(Face&f,int r){++profiles;Face need=L(f,0);if(excess(need)>0)return;++fit;for(int k=1;k<n;k++){if(M[k]*r>I(N)*scale)break;if(I(excess(L(f,k)))*scale>=M[k]*r)return;}++oldfail;
for(int k=1;k<n;k++){if(M[k]*r>I(N)*scale)break;if(I(new_excess(L(f,k)))*scale>=M[k]*r)return;}++layerfail;
if(!feasible(need))return;
++newfail;if(!exact_feasible(need))return;++exactfail;if(!joint_feasible(need,f,r))return;++jointfail;Face aneed=active_L(f,0);if(!feasible(aneed)||!joint_feasible(aneed,f,r,true))return;++activefail;if(!shapes(f,r))return;++shapefail;++rankhist[r];}
void enumerate(Face&f,int i,int r){if(i>linkH||f[i-1]==0){for(int j=i;j<=linkH;j++)f[j]=0;check(f,r);return;}int upper=min({bin(m,i),hi(i,f[i-1],m),cap[n]/2-r});for(int z=0;z<=upper;z++){f[i]=z;bool ok=true;int p=1;for(int j=1;j<=i+1;j++){p+=up[1][j-1][f[j-1]]+f[j-1];if(p>cap[j]){ok=false;break;}}if(ok)enumerate(f,i+1,r+z);}}
int main(){for(int i=0;i<=MAXN;i++)for(int j=0;j<=i;j++)C[i][j]=(j==0||j==i)?1:C[i-1][j-1]+C[i-1][j];edge_bounds();for(int i=1;i<=H;i++){lo[i].resize(bin(n,i)+1);for(int q=0;q<=bin(n,i);q++)lo[i][q]=kk(i,q,1);}capacities();constants();linkH=H-1;for(int k=0;k<=m;k++)for(int i=0;i<=m-k;i++){up[k][i].resize(bin(m,i)+1);for(int q=0;q<=bin(m,i);q++)up[k][i][q]=kk(m-i,q,k);}Face f{};f[0]=1;enumerate(f,1,1);cout<<"profiles="<<profiles<<" fit="<<fit<<" original residual="<<oldfail<<" after layer excess="<<layerfail<<" after mandatory cut="<<newfail<<" after exact constrained extension="<<exactfail<<" nodes="<<nodes<<" after joint radius test="<<jointfail<<" jointnodes="<<jointnodes<<" after active-coordinate refinement="<<activefail<<" after exact shapes="<<shapefail<<" shapes="<<shapeCount<<" surviving shapes="<<shapeSurvive<<" after integral joint charge="<<roundSurvive<<" after coordinate split="<<splitSurvive<<" after coordinate overlap="<<overlapSurvive<<" after weighted edge charge="<<edgeSurvive<<" shape nodes="<<shapeNodes<<"\n";assert(shapefail==0 && edgeSurvive==0);for(int i=0;i<1000;i++)if(rankhist[i])cout<<i<<':'<<rankhist[i]<<' ';cout<<'\n';}
