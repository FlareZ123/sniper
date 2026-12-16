// Agent20: complete degree-nine progression-A census over F_5.
// g++ -O3 -std=c++17 -o census height_four_quinary_progression_agent20.cpp
// ./census (or ./census start end for an exact class subrange)
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int Q=5, S=125, N=1953125;
int p[11], addt[S][S], mult[Q][S], inv[Q];
int add(int a,int b){int z=0,m=1;while(a||b){z+=m*addt[a%S][b%S];a/=S;b/=S;m*=S;}return z;}
int sc(int a,int c){int z=0,m=1;while(a){z+=m*mult[c][a%S];a/=S;m*=S;}return z;}
int sub(int a,int b){return add(a,sc(b,Q-1));}
int deg(int a){if(!a)return -1;int j=0;while(j<10&&a>=p[j+1])++j;return j;}
int lc(int a){return a/p[deg(a)];}
int rem(int a,int b){int d=deg(b),ib=inv[lc(b)];while(a&&deg(a)>=d){int j=deg(a);a=sub(a,p[j-d]*sc(b,(lc(a)*ib)%Q));}return a;}
int gcdp(int a,int b){while(b){int c=rem(a,b);a=b;b=c;}return a;}
int mul(int a,int b){int z=0,m=1;while(b){z=add(z,m*sc(a,b%Q));b/=Q;m*=Q;}return z;}
void init(){p[0]=1;for(int i=1;i<=10;i++)p[i]=p[i-1]*Q;for(int a=0;a<S;a++){for(int b=0;b<S;b++){int v=0;for(int j=0;j<3;j++)v+=p[j]*((a/p[j]%Q+b/p[j]%Q)%Q);addt[a][b]=v;}for(int c=0;c<Q;c++){int v=0;for(int j=0;j<3;j++)v+=p[j]*(a/p[j]%Q*c%Q);mult[c][a]=v;}}for(int a=1;a<Q;a++)for(int b=1;b<Q;b++)if(a*b%Q==1)inv[a]=b;}
vector<int> span(const vector<int>& b){vector<int> v{0};for(int a:b){int n=v.size();for(int c=1;c<Q;c++)for(int i=0;i<n;i++)v.push_back(add(v[i],sc(a,c)));}return v;}
vector<int> proj(const vector<int>& b){vector<int> v;vector<int> base{0};for(int a:b){for(int x:base)v.push_back(add(a,x));int n=base.size();for(int c=1;c<Q;c++)for(int i=0;i<n;i++)base.push_back(add(base[i],sc(a,c)));}return v;}
// All two-spaces are represented (perhaps repeatedly) by a monic b of
// larger leading degree and a projective c of strictly smaller degree.
bool poly_good(const array<int,4>& b){for(int j=1;j<4;j++){vector<int> lo(b.begin(),b.begin()+j);auto bb=span(lo), cc=proj(lo);for(int u:bb){int v=add(b[j],u);for(int c:cc)if(deg(gcdp(v,c))>=deg(v)-3)return false;}}return true;}
vector<int> irreducibles(){vector<int> irr;for(int d=1;d<=4;d++)for(int t=0;t<p[d];t++){int f=p[d]+t;bool ok=true;for(int h:irr){if(2*deg(h)>d)break;if(!rem(f,h)){ok=false;break;}}if(ok)irr.push_back(f);}assert(irr.size()==205);vector<int> f;for(int t=1;t<N;t++){if(t%Q==0)continue;int a=N+t;bool ok=true;for(int h:irr)if(!rem(a,h)){ok=false;break;}if(ok)f.push_back(t);}assert(f.size()==(N-p[3])/9);return f;}
// Mark all f mod v for monic degree-nine f in A*v+A*c, c a lower point.
// A=P_3. Precompute high-degree remainders so all candidate tests use
// one six-digit vector addition and one byte lookup.
vector<int> field_good(const array<int,4>& b,const vector<int>& candidates,bool verbose=false){vector<int> lo(b.begin(),b.begin()+3), lower=proj(lo), high=span(lo), live=candidates;for(int u:high){int v=add(b[3],u);assert(deg(v)==6);vector<unsigned char> bad(p[6]);for(int c:lower){vector<int> g;for(int j=0;j<4;j++)g.push_back(rem(c*p[j],v));auto w=span(g);for(int a:w)bad[a]=1;}vector<int> hh(p[3]);for(int j=0;j<p[3];j++)hh[j]=rem(N+j*p[6],v);size_t n=0;for(int f:live){int a=f%p[6],h=hh[f/p[6]];int r=addt[a%S][h%S]+S*addt[a/S][h/S];if(!bad[r])live[n++]=f;}live.resize(n);if(verbose)cerr<<n<<" ";if(live.empty())break;}if(verbose)cerr<<"\n";return live;}
int norm(int a){return sc(a,inv[lc(a)]);}
bool direct(const array<int,4>& b,int f){auto aa=proj({1,Q,p[2],p[3]});auto bb=proj(vector<int>(b.begin(),b.end()));vector<int> w;for(int a:aa)for(int c:bb){int v=rem(mul(a,c),f);if(!v)return false;w.push_back(norm(v));}sort(w.begin(),w.end());return adjacent_find(w.begin(),w.end())==w.end();}
vector<vector<int>> divs;
int monic(int f){return sc(f,inv[lc(f)]);}
int affine(int f,int a,int b){int z=0;for(int i=deg(f);i>=0;i--){z=add(mul(z,b+a*Q),f/p[i]%Q);}return monic(z);}
vector<int> b0reps(){vector<int> r;for(int d=0;d<=3;d++)for(int f=p[d];f<2*p[d];f++){int m=f;for(int a=1;a<Q;a++)for(int b=0;b<Q;b++)m=min(m,affine(f,a,b));if(m==f)r.push_back(f);}return r;}
void prepare_divs(){divs.resize(p[6]);for(int d=1;d<=5;d++)for(int g=p[d];g<2*p[d];g++)for(int j=0;j<=5-d;j++)for(int h=p[j];h<2*p[j];h++){int c=mul(g,h);assert(c<p[6]);divs[c].push_back(g);}}
int reduce(int f,const vector<int>& b){for(int j=(int)b.size()-1;j>=0;j--){int d=deg(b[j]);int c=f/p[d]%Q;if(c)f=sub(f,sc(b[j],c));}return f;}
vector<int> extend(const vector<int>& b){int j=b.size(), d=3+j, cut=d-3;assert(j>=1&&j<=3);int pivot=deg(b[0]);vector<unsigned char> mark(p[4]);int nmarked=0;auto points=proj(b);vector<int> ds;for(int c:points)for(int g:divs[c])if(deg(g)>=cut)ds.push_back(g);sort(ds.begin(),ds.end());ds.erase(unique(ds.begin(),ds.end()),ds.end());sort(ds.begin(),ds.end(),[](int a,int b){return deg(a)<deg(b);});for(int g:ds){int t=d-deg(g);int a=reduce(sub(g*p[t],p[d]),b);assert(a<p[4]&&a/p[pivot]%Q==0);vector<int> dirs;for(int i=0;i<t;i++){int v=reduce(g*p[i],b);assert(v<p[4]&&v/p[pivot]%Q==0);if(v)dirs.push_back(v);}auto vs=span(dirs);for(int v:vs){int x=add(a,v);if(!mark[x]){mark[x]=1;nmarked++;}}if(nmarked==p[3])return {};}
vector<int> ext;for(int x=0;x<p[4];x++)if(x/p[pivot]%Q==0&&!mark[x])ext.push_back(p[d]+x);assert(ext.size()+nmarked==p[3]);return ext;}

int main(int argc,char**argv) {
    init(); prepare_divs();
    const auto reps=b0reps();
    const vector<int> expected_reps={1,5,25,26,27,125,126,130,131,132,135,136,137};
    assert(reps==expected_reps);
    const auto ff=irreducibles();
    cout << "irreducibles=" << ff.size() << "\n";
    int begin=argc>1 ? stoi(argv[1]) : 0;
    int end=argc>2 ? stoi(argv[2]) : (int)reps.size();
    assert(0<=begin && begin<=end && end<=(int)reps.size());
    const int expected[13][3]={{125,5050,780},{100,5038,814},{100,4070,860},
        {80,3856,804},{120,4051,648},{100,4070,580},{96,4056,638},
        {64,2098,580},{124,4754,596},{96,4058,621},{96,4059,609},
        {124,4749,561},{80,3109,578}};
    uint64_t total2=0,total3=0,total4=0,totalw=0;
    for(int r=begin;r<end;r++) {
        vector<int> b{reps[r]}; const auto e1=extend(b);
        uint64_t c2=e1.size(), c3=0,c4=0,cw=0;
        for(int b1:e1) {
            b.push_back(b1); const auto e2=extend(b); c3+=e2.size();
            for(int b2:e2) {
                b.push_back(b2); const auto e3=extend(b); c4+=e3.size();
                for(int b3:e3) {
                    const array<int,4> a={b[0],b[1],b[2],b3};
                    assert(poly_good(a));
                    const auto w=field_good(a,ff);
                    for(int f:w) {
                        assert(direct(a,N+f));
                        cout<<"WITNESS "<<N+f;for(int x:a)cout<<" "<<x;
                        cout<<"\n";cw++;
                    }
                }
                b.pop_back();
            }
            b.pop_back();
        }
        cout<<"CENSUS rep="<<r<<" b0="<<reps[r]<<" good2="<<c2
            <<" good3="<<c3<<" good4="<<c4<<" field="<<cw<<"\n";
        assert(c2==expected[r][0] && c3==expected[r][1] && c4==expected[r][2] && cw==0);
        total2+=c2;total3+=c3;total4+=c4;totalw+=cw;
    }
    cout<<"TOTAL good2="<<total2<<" good3="<<total3<<" good4="<<total4<<" field="<<totalw<<"\n";
    if(begin==0 && end==13) {
        assert(total2==1305 && total3==53018 && total4==8669 && totalw==0);
        cout << "PASS complete progression-A census\n";
    }
}
