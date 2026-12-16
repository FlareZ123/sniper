// Numerical diagnostic ONLY; the continuum theorem is analytic.
// Compile: c++ -O3 -std=c++17 check_nonlinear_cap110.cpp -o checkcap
// Run: ./checkcap 65536 16384
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdlib>
#include <iomanip>
#include <iostream>
#include <vector>
using namespace std;
struct Interp {int j, k; double u;};
static Interp interp(double x, int lo, int hi, int N) {
  double z = x*N-.5;
  if (z <= lo) return {lo,lo,0};
  if (z >= hi) return {hi,hi,0};
  int j = (int)floor(z); return {j,j+1,z-j};
}
static double at(const vector<double>& f, const Interp& a) {
  return (1-a.u)*f[a.j] + a.u*f[a.k];
}
int main(int argc, char** argv) {
  int N = argc>1 ? atoi(argv[1]):65536;
  int M = argc>2 ? atoi(argv[2]):16384;
  assert(N>=16 && N%4==0 && M>=1);
  const double pi=acos(-1.0);
  vector<double> w(N/2); vector<Interp> p(N/2),q(N/2);
  for(int i=0;i<N/2;i++) {
    double x=(i+.5)/N;
    double perturb=sin(4*pi*x)/(24*pi);
    w[i]=.5+cos(4*pi*x)/6;
    p[i]=interp(.75-.5*x-perturb,N/2,3*N/4-1,N);
    q[i]=interp(.75+.5*x-perturb,3*N/4,N-1,N);
  }
  cout<<setprecision(10)<<"N="<<N<<" n="<<M<<"\n";
  for(int rapid=0;rapid<2;rapid++) {
    vector<double> g(N),e(N),f(N);
    for(int i=0;i<N;i++) {
      double r=abs((i+.5)/N-.5);
      g[i]=rapid?exp(-1/r):r; e[i]=g[i];
    }
    double oldm=0; for(double x:e) oldm+=x/N;
    for(int n=1;n<=M;n++) {
      for(int i=0;i<N/2;i++) f[i]=min(g[i],w[i]*at(e,p[i])+(1-w[i])*at(e,q[i]));
      for(int i=N/2;i<N;i++) f[i]=min(g[i],e[N-1-i]);
      e.swap(f);
      // Diagnostic masses from the midpoint grid; not an exact invariant quadrature.
      if ((n&(n-1))==0 || n==M || n==M-1) {
        double m=0,amax=0; for(double x:e) {m+=x/N; amax=max(amax,x);}
        cout<<(rapid?"rapid":"linear")<<" "<<n<<" "<<m<<" "
            <<(rapid ? -log(m)/sqrt((double)n) : n*m)<<" sup/m="<<amax/m<<"\n";
        if(n==M-1) oldm=m;
        if(n==M && n>1) {
          double D=rapid?1/(3*(-log(m))):m/10;
          cout<<"  last-step loss/(m D)="<<(oldm-m)/(m*D)<<"\n";
        }
      }
    }
  }
}
