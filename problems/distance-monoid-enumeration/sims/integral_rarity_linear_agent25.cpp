// Exact independent finite diagnostics of the deletion proof and improved
// plateau decoder. Enumerates all (not necessarily integral) distance monoids
// on n<=8 positives. The analytic counting theorem needs no census.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
using namespace std;
using T = vector<vector<int>>;
int sz(const T&t){return int(t.size())-1;}
T blank(int n){T t(n+1,vector<int>(n+1));for(int i=0;i<=n;i++)t[0][i]=t[i][0]=i;return t;}
bool assoc(const T&t){int n=sz(t);for(int i=1;i<=n;i++)for(int j=1;j<=n;j++)for(int k=1;k<=n;k++)if(t[t[i][j]][k]!=t[i][t[j][k]])return false;return true;}
vector<bool> outputs(const T&t){int n=sz(t);vector<bool>d(n+1);for(int i=1;i<=n;i++)for(int j=i;j<=n;j++)if(t[i][j]>j)d[t[i][j]]=true;return d;}
int down(int x,int a){assert(x!=a);return x-(x>a);}
int up(int x,int a){return x+(x>=a);}
T del(const T&t,int a){int n=sz(t);T b=blank(n-1);for(int i=0;i<=n-1;i++)for(int j=0;j<=n-1;j++){int x=t[up(i,a)][up(j,a)];b[i][j]=x-(x>=a);}return b;}
string key(const T&t){string s;for(int i=1;i<=sz(t);i++)for(int j=i;j<=sz(t);j++)s.push_back(char(t[i][j]));return s;}
pair<int,int> witness(const T&t,int r){for(int i=1;i<r;i++)for(int j=i;j<r;j++)if(t[i][j]==r)return {i,j};assert(false);return {0,0};}
int firstfixed(const T&t){for(int i=1;i<=sz(t);i++)if(t[1][i]==i)return i;assert(false);return 0;}
pair<int,int> highestfiber(const T&t){int n=sz(t);for(int i=n;i>=1;i--)if(t[1][i]!=i){int f=t[1][i],a=i;while(a>1&&t[1][a-1]==f)--a;return {a,f};}return {0,0};}
T restore_row(T t,int r,int e){int n=sz(t);auto [i,j]=witness(t,r);for(int x=1;x<=n;x++){if(x<=e)t[r][x]=t[x][r]=e;else t[r][x]=t[x][r]=t[i][t[j][x]];}return t;}
T restore_promote(const T&b,int r){int n=sz(b)+1,g=r-1;T t=blank(n);for(int i=1;i<n;i++)for(int j=1;j<n;j++){int out=b[i][j]==g?r:up(b[i][j],r);t[up(i,r)][up(j,r)]=out;}return t;}
T restore_copy(const T&b,int a,int f,const set<pair<int,int>>& promoted){int n=sz(b)+1;T t=blank(n);for(int i=1;i<n;i++)for(int j=1;j<n;j++)t[up(i,a)][up(j,a)]=promoted.count({i,j})?a:up(b[i][j],a);for(int x=1;x<=n;x++)if(x!=a)t[a][x]=t[x][a]=t[f][x];t[a][a]=t[f][f];return t;}
struct Stats{
    uint64_t magmas=0,monoids=0,c1=0,c2=0,c3=0,idem=0,cube=0,plateau=0;
    int max_plateau=0,max_idem=0;
    map<string,array<int,3>> nonid;
    map<string,int> id;
    set<string> cubes;
};
void check(const T&t,Stats& s){
    ++s.monoids;int n=sz(t);auto d=outputs(t);
    if(t[1][1]>1){
        int e=firstfixed(t),p=t[1][1];
        if(p==e){
            ++s.c1;T b=del(t,e);assert(b[1][1]==e-1);
            T a=restore_promote(b,e);
            // e is restored from 1+1, including the row above e.
            assert(a[1][1]==e);
            for(int x=1;x<=n;x++)a[e][x]=a[x][e]=x<=e?e:a[1][a[1][x]];
            assert(a==t);assert(++s.nonid[key(b)][0]<=1);
        }else{
            int h=1;while(t[1][h]!=e)++h;
            int r=h;while(r<e&&!d[r])++r;assert(r<e);
            T b=del(t,r);int eb=down(e,r);
            if(r>h){
                ++s.c2;int ee=firstfixed(b);assert(ee==eb);
                int hh=1;while(b[1][hh]!=ee)++hh;assert(hh==h);
                auto dd=outputs(b);int g=hh;while(g<ee&&!dd[g])++g;assert(g==r-1);
                T a=restore_row(restore_promote(b,r),r,e);assert(a==t);
                assert(++s.nonid[key(b)][1]<=1);
            }else{
                ++s.c3;int g=h-1;int fixedcount=0;for(int x=1;x<=eb;x++)fixedcount+=b[1][x]==x;assert(fixedcount<=2);
                int gg=0;for(int x=1;x<n;x++)if(b[1][x]<eb)gg=x;assert(gg==g);
                if(b[1][1]==g){assert(p==g||p==h);++s.plateau;}else assert(p==up(b[1][1],h));
                // New decoder: the square p is the only binary choice; f^2
                // detects exactly the half of the collapsed plateau at h.
                T a=blank(n);
                for(int x=1;x<n;x++){
                    int out=b[1][x];
                    if(out==g)out=(p==h||b[down(p,h)][x]==eb)?h:g;
                    else out=up(out,h);
                    a[1][up(x,h)]=a[up(x,h)][1]=out;
                }
                a[1][h]=a[h][1]=e;
                for(int i=1;i<n;i++)for(int j=1;j<n;j++){
                    int out=b[i][j];
                    if(out==g){int fi=a[1][up(i,h)];out=(fi==h||b[down(fi,h)][j]==eb)?h:g;}
                    else out=up(out,h);
                    a[up(i,h)][up(j,h)]=out;
                }
                a=restore_row(a,h,e);assert(a==t);
                int count=++s.nonid[key(b)][2];assert(count<=4);s.max_plateau=max(s.max_plateau,count);
            }
        }
    }else{
        ++s.idem;T a=t;vector<int> labels(n+1);for(int i=0;i<=n;i++)labels[i]=i;vector<int> removed;
        while(true){auto [r,f]=highestfiber(a);if(!r||r!=f-1||outputs(a)[r])break;
            removed.push_back(labels[r]);labels.erase(labels.begin()+r);a=del(a,r);assert(assoc(a));}
        T b;T rec;auto [r,f]=highestfiber(a);int m=sz(a);
        if(!r){b=del(a,1);rec=blank(m);for(int i=1;i<=m;i++)rec[1][i]=rec[i][1]=i;for(int i=1;i<m;i++)for(int j=1;j<m;j++)rec[i+1][j+1]=b[i][j]+1;}
        else{
            b=del(a,r);int gg=0,ff=0;set<pair<int,int>> changes;
            for(int i=1;i<m;i++)for(int j=1;j<m;j++){
                int l=b[1][b[i][j]],rr=b[b[1][i]][j];
                if(l!=rr){assert(l==b[i][j]);if(gg){assert(gg==l&&ff==rr);}gg=l;ff=rr;changes.insert({i,j});}
            }
            int aa;
            if(gg){aa=gg+1;assert(up(ff,aa)==f);}else{auto [aa0,ff0]=highestfiber(b);assert(aa0);aa=aa0;assert(up(ff0,aa)==f);}
            assert(aa==r);rec=restore_copy(b,aa,f,changes);
        }
        assert(rec==a);
        // Encode stripped original positions and independently reverse them.
        sort(removed.begin(),removed.end());string k;for(int x:removed)k.push_back(char(x));k.push_back(char(0));k+=key(b);
        int cnt=++s.id[k];assert(cnt<=2);s.max_idem=max(s.max_idem,cnt);
        for(int x:removed){int pos=lower_bound(labels.begin(),labels.end(),x)-labels.begin();rec=restore_copy(rec,pos,pos+1,{});labels.insert(labels.begin()+pos,x);}
        assert(rec==t);
    }
    bool cube=true;for(int i=1;i<=n&&cube;i++)for(int j=1;j<=n;j++)if(t[1][t[i][j]]!=n){cube=false;break;}
    if(cube){++s.cube;int c=1;while(t[1][c]!=n)++c;T b=del(t,c);assert(s.cubes.insert(key(b)).second);
        if(c==1){T a=blank(n);for(int i=1;i<=n;i++)for(int j=1;j<=n;j++)a[i][j]=n;assert(a==t);}
        else{int g=0;for(int x=1;x<n;x++)if(b[1][x]<n-1)g=x;assert(g==c-1);T a=restore_promote(b,c);for(int x=1;x<=n;x++)a[c][x]=a[x][c]=n;assert(a==t);}
    }
}
void enumerate(T&t,int i,int j,Stats&s){int n=sz(t);if(i>n){++s.magmas;if(assoc(t))check(t,s);return;}
    int lo=max(j,t[i-1][j]);if(j>i)lo=max(lo,t[i][j-1]);else lo=max(lo,t[i-1][i]);
    for(int v=lo;v<=n;v++){t[i][j]=t[j][i]=v;if(j==n)enumerate(t,i+1,i+1,s);else enumerate(t,i,j+1,s);}
}
int main(int argc,char**argv){int maxn=argc>1?stoi(argv[1]):8;for(int n=1;n<=maxn;n++){Stats s;T t=blank(n);enumerate(t,1,1,s);cout<<n<<" "<<s.magmas<<" "<<s.monoids<<" "<<s.c1<<" "<<s.c2<<" "<<s.c3<<" "<<s.idem<<" "<<s.cube<<" "<<s.plateau<<" "<<s.max_plateau<<" "<<s.max_idem<<endl;assert(s.c1+s.c2+s.c3+s.idem==s.monoids);}cout<<"PASS independent exact deletion, square decoder, and reconstruction\n";}
