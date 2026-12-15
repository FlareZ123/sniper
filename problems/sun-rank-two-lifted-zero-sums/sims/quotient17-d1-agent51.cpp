// Agent 51: sharp p17 d=1 exact necessary-condition census and certificates.
#define main previous_histogram_main
#include "quotient17-histogram-agent51.cpp"
#undef main
#include <bitset>
#include <functional>
using Row=array<int,17>;
struct Basis{
    array<Row,16>b{};
    int add(Row a){
        for(int i=0;i<16;++i){
            if(!a[i])continue;
            if(b[i][i]){
                int f=a[i];for(int j=i;j<17;++j)a[j]=(a[j]+289-f*b[i][j])%17;
            }else{
                int inv=1;while(a[i]*inv%17!=1)++inv;
                for(int j=i;j<17;++j)a[j]=a[j]*inv%17;
                b[i]=a;return i;
            }
        }
        return a[16]?-2:-1;
    }
    void undo(int i){if(i>=0)b[i].fill(0);}
};
struct Eq{unsigned mask;Row row;};
Eq equation(vector<int>a){Eq e{};int sum=0;for(int x:a){e.mask|=1u<<(x-1);++e.row[x-1];sum+=x;}assert(sum%17==0);e.row[16]=(17-sum/17)%17;return e;}
vector<Eq> pairs,triples;
array<vector<Eq>,16> touch;
array<Eq,16> repeat;
int pc(unsigned m){return __builtin_popcount(m);}
unsigned paired(unsigned S){unsigned P=0;for(int i=0;i<16;++i)if((S&(1u<<i))&&(S&(1u<<(15-i))))P|=1u<<i;return P;}
void rows(){
    for(int a=1;a<17;++a){
        repeat[a-1]=equation({a,a,17-(2*a%17)});
        triples.push_back(repeat[a-1]);
        for(int b=a+1;b<17;++b){
            if((a+b)%17==0)pairs.push_back(equation({a,b}));
            for(int c=b+1;c<17;++c)if((a+b+c)%17==0){
                Eq e=equation({a,b,c});triples.push_back(e);
                for(int x:{a,b,c})touch[x-1].push_back(e);
            }
        }
    }
}
int tab[17][17];
long long include_tests=0;
void table(){
    for(auto &r:tab)fill(begin(r),end(r),-1);
    for(unsigned S=1;S<(1u<<16);++S){
        int n=pc(S);if(n<9)continue;
        unsigned P=paired(S);vector<int>A;for(int i=0;i<16;++i)if(P&(1u<<i))A.push_back(i);
        Basis B;for(auto e:pairs)if((S&e.mask)==e.mask){int x=B.add(e.row);assert(x!=-2);}
        function<void(int,int,unsigned)>dfs=[&](int i,int t,unsigned H){
            if(i==(int)A.size()){
                int h=t,r=n;
                for(int j=0;j<16;++j)if((S&(1u<<j))&&!(H&(1u<<j))){
                    auto e=repeat[j];bool ok=true;
                    if((S&e.mask)==e.mask&&(H&e.mask)){
                        int x=B.add(e.row);if(x==-2){--r;ok=false;}else B.undo(x);
                    }
                    if(ok&&!(P&(1u<<j)))++h;
                }
                tab[n][h]=max(tab[n][h],r);return;
            }
            int q=A[i];vector<int>added;bool ok=true;
            for(auto e:touch[q])if((S&e.mask)==e.mask){
                int x=B.add(e.row);if(x==-2){ok=false;break;}if(x>=0)added.push_back(x);
            }
            if(ok&&(S&repeat[q].mask)==repeat[q].mask){
                int x=B.add(repeat[q].row);if(x==-2)ok=false;else if(x>=0)added.push_back(x);
            }
            ++include_tests;
            if(ok)dfs(i+1,t+1,H|(1u<<q));
            for(int x:added)B.undo(x);
            dfs(i+1,t,H);
        };
        dfs(0,0,0);
    }
    for(int n=9;n<=16;++n)for(int h=15;h>=0;--h)tab[n][h]=max(tab[n][h],tab[n][h+1]);
}
bool check_table(){
    const vector<vector<int>>expect={
        vector<int>(10,9),vector<int>(11,10),vector<int>(11,11),
        {12,12,12,12,12,12,12,12,12,10},vector<int>(9,13),
        {14,14,14,14,14,14,14,13},{15,15,15,15,14},{16,15,14}};
    for(int n=9;n<=16;++n){
        cout<<"n="<<n<<" Rmax";for(int h=0;h<=n;++h){
            cout<<" "<<tab[n][h];int e=h<(int)expect[n-9].size()?expect[n-9][h]:-1;
            if(tab[n][h]!=e)return false;
        }cout<<endl;
    }
    cout<<"include tests="<<include_tests<<endl;
    return include_tests==2380567;
}
bool closure(){
    long long tested=0;
    for(unsigned S=1;S<(1u<<16);++S){
        if(pc(S)!=13)continue;
        unsigned P=paired(S);
        Basis B;for(auto e:pairs)if((S&e.mask)==e.mask){int x=B.add(e.row);assert(x!=-2);}
        vector<Eq>T;for(auto e:triples)if((S&e.mask)==e.mask)T.push_back(e);
        for(unsigned H=S;H;H=(H-1)&S){
            if(pc(H)!=8)continue;
            ++tested;Basis C=B;unsigned U=P;vector<bool>seen(T.size(),false);
            bool ok=true,changed=true;
            while(changed&&ok){
                changed=false;
                for(int i=0;i<(int)T.size();++i)if(!seen[i]){
                    auto e=T[i];if((e.mask&H&U)||((e.mask&H)==e.mask)){
                        seen[i]=true;
                        if(C.add(e.row)==-2){ok=false;break;}
                        if((U&e.mask)!=e.mask){U|=e.mask;changed=true;}
                    }
                }
            }
            if(ok){cout<<"CONSISTENT "<<S<<" "<<H<<endl;return false;}
        }
    }
    cout<<"uniform closure cases="<<tested<<endl;
    return tested==720720;
}
vector<int>zero={2,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1};
bool greedy1(const vector<int>&v,int mode,int flip){
    vector<Layer>L;
    for(int i=0;i<(int)v.size();++i)for(int l=0;l<3;++l){int n=(v[i]+2-l)/3;if(n)L.push_back({i,n});}
    for(int s:zero)L.push_back({-1,s});
    int used=0;
    for(int side=0;side<2;++side){
        int need=(side^flip)?16:17;
        while(need>0){
            int best=-1,br=0,bs=0,be=0,score=-1000000,den=1;
            for(int i=0;i<(int)L.size();++i)for(int r=1;r<=L[i].n;++r){
                int x=L[i].fiber<0,e=min({need,16,r*(L[i].n+x-r)}),s=max(r,r+(e+r-1)/r-x);
                if(e<=0||s>L[i].n||used+r>17)continue;
                int w,d=1;
                if(mode==0)w=100*(e/r)-10*r-s;
                else if(mode==1)w=100*e-30*r-s;
                else if(mode==2)w=100*e-5*r-s;
                else{w=100*e+r*(-10*r-s+10*x);d=r;}
                if(w*den>score*d){best=i;br=r;bs=s;be=e;score=w;den=d;}
            }
            if(best<0)return false;
            L[best].n-=bs;need-=be;used+=br;
        }
    }
    vector<int>rem(v.size());for(auto l:L)if(l.fiber>=0)rem[l.fiber]+=l.n;
    int c=0;for(int n:rem)c+=min(17-used,n);return c>=16;
}
int E[52][52];
void quotient_excess(){
    for(int n=0;n<=51;++n){
        int a=(n+2)/3,b=(n+1)/3,c=n/3;
        for(int i=0;i<=a;++i)for(int j=0;j<=b;++j)for(int k=0;k<=c;++k)
            E[n][i+j+k]=max(E[n][i+j+k],min(16,i*(a-i)+j*(b-j)+k*(c-k)));
    }
}
bool grouped(const vector<int>&v){
    array<int,8>n{};for(int m:v)for(int l=0;l<3;++l)++n[(m+2-l)/3];
    vector<pair<int,int>>ss;for(int s=7;s>=1;--s)if(n[s])ss.push_back({s,n[s]});
    vector<vector<int>>suf(ss.size()+1);
    for(int i=(int)ss.size()-1;i>=0;--i){
        auto [s,c]=ss[i];suf[i]=suf[i+1];
        for(int j=0;j<c;++j)for(int w=s-1;w>0;w-=2)suf[i].push_back(w);
        sort(suf[i].rbegin(),suf[i].rend());
    }
    function<bool(int,int,int,int,bitset<128>)>go=[&](int i,int t,int x,int e,bitset<128>mask){
        if(e>=16)for(int a=0;a<=x;++a)if(mask[a]){
            int da=max(0,17-a),db=max(0,16-x+a),need=da+db;
            if(need<=17&&need-(da>=2||db>=2)<=17-t)return true;
        }
        if(i==(int)ss.size()||t==17)return false;
        vector<int>g=suf[i];g.insert(g.end(),zero.begin(),zero.end());sort(g.rbegin(),g.rend());
        int upper=x;for(int j=0;j<min(17-t,(int)g.size());++j)upper+=g[j];if(upper<33)return false;
        auto [s,c]=ss[i];if(go(i+1,t,x,e,mask))return true;
        for(int r=1;r<=max(1,s/2);++r){
            int w=r*(s-r);auto m=mask;
            for(int q=1;q<=min(c,(17-t)/r);++q){
                m|=m<<w;if(go(i+1,t+q*r,x+q*w,min(16,e+E[c][q]),m))return true;
            }
        }
        return false;
    };
    return go(0,0,0,0,bitset<128>(1));
}
long long admissible=0,gcount=0,ccount=0,residual=0;
vector<int>v;
bool hist(int left,int cap,int h7,int h5,int h4,int R,vector<int>g){
    if(left==0){
        int n=v.size();if(n>=9&&tab[n][h4]<R)return true;
        ++admissible;
        for(int m=0;m<4;++m)for(int f=0;f<2;++f)if(greedy1(v,m,f)){++gcount;return true;}
        if(grouped(v)){++ccount;return true;}
        ++residual;
        cout<<"closure residual";for(int x:v)cout<<" "<<x;cout<<endl;
        return n==13&&h4==8&&h5==8&&all_of(v.begin()+8,v.end(),[](int m){return m==3;});
    }
    if(v.size()==16||left>(16-(int)v.size())*cap)return true;
    for(int m=min(cap,left);m>=1;--m){
        if(h7+(m>=7)>6||h5+(m>=5)>8)continue;
        auto gg=g;for(int l=0;l<3;++l)for(int s=(m+2-l)/3-1;s>0;s-=2)gg.push_back(s);
        sort(gg.rbegin(),gg.rend());if(gg.size()>6)gg.resize(6);
        if(accumulate(gg.begin(),gg.end(),0)>16)continue;
        v.push_back(m);bool ok=hist(left-m,m,h7+(m>=7),h5+(m>=5),h4+(m>=4),R+(m>=2),gg);v.pop_back();
        if(!ok)return false;
    }
    return true;
}
int main(){
    rows();table();if(!check_table())return 1;
    quotient_excess();if(!hist(80,19,0,0,0,0,{2,1,1,1,1,1}))return 2;
    cout<<"admissible="<<admissible<<" greedy="<<gcount<<" grouped="<<ccount<<" residual="<<residual<<endl;
    if(admissible!=747||gcount!=656||ccount!=77||residual!=14)return 3;
    return closure()?0:4;
}
