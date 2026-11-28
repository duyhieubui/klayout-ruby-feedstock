About klayout-ruby-feedstock
============================

Feedstock license: [BSD-3-Clause](https://github.com/duyhieubui/klayout-ruby-feedstock/blob/main/LICENSE.txt)

Home: https://www.klayout.de/

Package license: GPL-3.0-or-later

Summary: Ruby-enabled KLayout executable for DRC and XOR runsets

Development: https://github.com/KLayout/klayout

Current build status
====================


<table><tr>
    <td>GitHub Actions</td>
    <td>
      <a href="https://github.com/duyhieubui/klayout-ruby-feedstock/actions/workflows/conda-build.yml">
        <img src="https://github.com/duyhieubui/klayout-ruby-feedstock/actions/workflows/conda-build.yml/badge.svg?event=push&branch=main">
      </a>
    </td>
  </tr>
</table>

Current release info
====================

| Name | Downloads | Version | Platforms |
| --- | --- | --- | --- |
| [![Conda Recipe](https://img.shields.io/badge/recipe-klayout--ruby-green.svg)](https://anaconda.org/duyhieu/klayout-ruby) | [![Conda Downloads](https://img.shields.io/conda/dn/duyhieu/klayout-ruby.svg)](https://anaconda.org/duyhieu/klayout-ruby) | [![Conda Version](https://img.shields.io/conda/vn/duyhieu/klayout-ruby.svg)](https://anaconda.org/duyhieu/klayout-ruby) | [![Conda Platforms](https://img.shields.io/conda/pn/duyhieu/klayout-ruby.svg)](https://anaconda.org/duyhieu/klayout-ruby) |

Installing klayout-ruby
=======================

Installing `klayout-ruby` from the `duyhieu/label/conda-forge` channel can be achieved by adding `duyhieu/label/conda-forge` to your channels with:

```
conda config --add channels duyhieu/label/conda-forge
conda config --set channel_priority strict
```

How to use
----------

<details>
<summary>With conda</summary>

```
conda install klayout-ruby
```

</details>

<details>
<summary>With mamba</summary>

```
mamba install klayout-ruby
```

</details>

<details>
<summary>With pixi</summary>

```
# for adding to your local project
pixi add klayout-ruby
# for installing globally
pixi global install klayout-ruby
```

</details>

Search package versions
-----------------------

It is possible to list all of the versions of `klayout-ruby` available on your platform:

<details>
<summary>With conda</summary>

```
conda search klayout-ruby --channel duyhieu/label/conda-forge
```

</details>

<details>
<summary>With mamba</summary>

```
mamba search klayout-ruby --channel duyhieu/label/conda-forge
```

</details>

<details>
<summary>With pixi</summary>

```
pixi search klayout-ruby --channel duyhieu/label/conda-forge
```

</details>

<details>
<summary>With mamba repoquery, which may provide more information</summary>

```
# Search all versions available on your platform:
mamba repoquery search klayout-ruby --channel duyhieu/label/conda-forge

# List packages depending on `klayout-ruby`:
mamba repoquery whoneeds klayout-ruby --channel duyhieu/label/conda-forge

# List dependencies of `klayout-ruby`:
mamba repoquery depends klayout-ruby --channel duyhieu/label/conda-forge
```

</details>




Updating klayout-ruby-feedstock
===============================

If you would like to improve the klayout-ruby recipe or build a new
package version, please fork this repository and submit a PR. Upon submission,
your changes will be run on the appropriate platforms to give the reviewer an
opportunity to confirm that the changes result in a successful build. Once
merged, the recipe will be re-built and uploaded automatically to the
`duyhieu` channel, whereupon the built conda packages will be available for
everybody to install and use from the `duyhieu` channel.
Note that all branches in the duyhieubui/klayout-ruby-feedstock are
immediately built and any created packages are uploaded, so PRs should be based
on branches in forks, and branches in the main repository should only be used to
build distinct package versions.

In order to produce a uniquely identifiable distribution:
 * If the version of a package **is not** being increased, please add or increase
   the [``build/number``](https://docs.conda.io/projects/conda-build/en/latest/resources/define-metadata.html#build-number-and-string).
 * If the version of a package **is** being increased, please remember to return
   the [``build/number``](https://docs.conda.io/projects/conda-build/en/latest/resources/define-metadata.html#build-number-and-string)
   back to 0.

Feedstock Maintainers
=====================

* [@duyhieubui](https://github.com/duyhieubui/)

